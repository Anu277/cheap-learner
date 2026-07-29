---
title: Kafka Topics & Partitions
section: Streaming
order: 20
keywords: kafka, topic, topics, partition, broker, producer, consumer, streaming, offset, message queue
description: What a Kafka topic is, why it's split into partitions, and how producers and consumers use it. (DEMO note — safe to delete.)
---

# Kafka Topics & Partitions

> **DEMO note** — here to test search & styling. Delete it anytime.

A **topic** in Kafka is a named category (a *log*) that messages are written to —
like a channel. (This is why "topic" is a real keyword, not filler: **Kafka has topics.**)

## Partitions

A topic is split into **partitions** so it can scale:

- Each partition is an ordered, append-only sequence of messages.
- Each message has an **offset** (its position number).
- More partitions = more parallelism.

## Producers and consumers

```text
Producer ──writes──▶  [ Topic: "orders" ]  ──reads──▶ Consumer
                       ├─ partition 0: msg0, msg1, msg2…
                       ├─ partition 1: msg0, msg1…
                       └─ partition 2: msg0…
```

| Term | Meaning |
|------|---------|
| Broker | A Kafka server that stores partitions |
| Producer | Writes messages to a topic |
| Consumer | Reads messages from a topic |
| Offset | A message's position in a partition |

The mental model: a topic is a **durable, ordered log** that many producers write to
and many consumers read from, at their own pace.
