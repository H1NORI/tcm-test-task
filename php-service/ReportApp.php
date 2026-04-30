<?php

class ReportApp
{
    private array $orders;
    private string $file;
    private array $validOrders = [];
    private array $stats = [];

    public function __construct(array $orders, string $file)
    {
        $this->orders = $orders;
        $this->file = $file;

        $this->log("Start report");
    }

    public function process(): void
    {
        foreach ($this->orders as $order) {
            if ($this->isValid($order)) {
                $this->validOrders[] = $order;
            }
        }

        $this->calculate();
    }

    private function isValid(array $order): bool
    {
        return isset($order['status'], $order['amount'])
            && $order['status'] === 'paid'
            && $order['amount'] > 0;
    }

    private function calculate(): void
    {
        $total = array_sum(array_column($this->validOrders, 'amount'));
        $count = count($this->validOrders);
        $avg = $count ? $total / $count : 0;

        $this->stats = [
            'total' => $total,
            'count' => $count,
            'avg' => $avg
        ];
    }

    public function summary(): string
    {
        return
            "Valid orders: {$this->stats['count']}\n" .
            "Total paid: {$this->stats['total']}\n" .
            "Avg amount: {$this->stats['avg']}\n";
    }

    public function write(): void
    {
        $content = $this->summary();
        $tmpFile = $this->file . '.tmp';

        try {
            if (file_put_contents($tmpFile, $content, LOCK_EX) === false) {
                throw new RuntimeException("Failed to write temp file");
            }

            if (!rename($tmpFile, $this->file)) {
                throw new RuntimeException("Failed to move temp file");
            }

            $this->log("File: {$this->file}");
        } catch (Throwable $e) {
            $this->log("Error: " . $e->getMessage());

            if (file_exists($tmpFile)) {
                unlink($tmpFile);
            }
        }
    }

    private function log(string $message): void
    {
        echo $message . PHP_EOL;
    }

    public function __destruct()
    {
        $this->log("Report finished");
    }
}
