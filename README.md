# KNOWLEDGE REPRESENTATION AND REASONING GROUP ASSIGNMENT 1

**Course** : Knowledge Representation and Reasoning
**Assignment** : Group Assignment 1
**Project** : Local Shop Inventory Management System.

## GROUP MEMBERS

1. Timothy Mbugua - C026-01-0901/2025
2. Daniel Kinyanjui - C026-01-0911/2025
3. Ashley Moseti - C026-01-0951/2025 
4. Stacy Wanjiku - C026-01-0971/2025
5. Rihanna Murugi - C026-01-2921/2025


## Introduction:

When I was at home over the break, I spent some time observing how the small local shop near our place runs its daily business. 
We noticed that the shopkeeper manages everything manually ,the restocking and having to track expiry dates of goods from memory.
While that works for most of the time ,we realized that it frequently leads to issues like running out of items regularly 
and some perishable items end up expiring or spoiling. This leads to massive losses sometimes if not properly tracked.
That made me realize that a simple automated system could make such a huge difference for these shopkeepers.

## Problem statement:

The two main problems I identified were ;

1.Running out of stock unexpectedly: 

Most popular items get sold out before the shopkeeper notices leading to lost sales.

2. Items expiring on shelves: 

Some perishable goods like milk or bread end up expiring before being sold leading to losses
if not properly tracked.

## Why I thought it concerns computer science:

- The problem has simple facts like products ,expiry dates and stocks that can be represented as simple logic facts.
- It's easy to implement in a language like Prolog since it's easy to search through the facts and rules to alert the 
shopkeeper when to restock.
- It's easy to expand or flexible since if we want to add new rules and facts later, we can simply add new logic lines without breaking the system.

This way we could be able to solve a problem for the local shops to prevent losses and reduce their manual workload.

## Facts on the shop problem.

### Item types:

- Milk,eggs and bread are perishable.
- Sugar,soda, cooking oil and maize flour are non-perishable.

### Shelf-life:
- Milk lasts 3 days.
- Bread lasts 4 days.
- Eggs last 21 days
- Sugar, cooking oil and maize flour last 180 days.

### Current stock:

(how much of the product is left)

- Milk:4 left
- Bread:3 left
- Eggs:20 left
- Sugar:16 left
- Cooking oil:7 left
- Maize flour:10 left
- Soda:50 left

### Minimum stock:

(When the stock is too low and it’s time to restock)

- Milk minimum quantity is 5 .
- Bread minimum quantity is 6.
- Egg minimum quantity is 13.
- Sugar minimum quantity is 10.
- Cooking oil minimum quantity is 5.
- Maize flour minimum quantity is 8.
- Soda minimum quantity is 10.

### Delivery days:

- Milk and bread are delivered every day.
- Sugar,soda, eggs, cooking oil and maize flour are delivered every Saturday.



