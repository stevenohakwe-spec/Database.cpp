# Employee Database Management System

A menu-driven employee database application written in C++. The program manages employee records, provides salary and division-level analysis, and supports local file storage through a console-based interface.

The project was developed to practice fundamental software engineering concepts, including data structures, algorithm design, file handling, debugging, and user interface design.

## Features

- Add and remove employee records.
- Display employee information in a formatted table.
- Import and export records using a local text file (`database.txt`).
- Identify the highest-paid employee overall and within each division.
- Calculate average salaries across the organization and within individual divisions.
- Evaluate salary distribution within divisions using a budget optimization check.
- Implement five sorting options: employee ID, surname, division ID, manager ID, and salary (ascending).
- Provide interactive menus, input checks, continuation prompts, and platform-dependent screen clearing.

## Employee Record Structure

| Field | Description |
| --- | --- |
| Position | Sequential record position |
| Employee ID | Employee identification number |
| Name | First and last name, stored as `First,Last` |
| Division ID | Employee's assigned division |
| Manager ID | Identification number of the employee's manager |
| Salary | Employee's salary |

## Technical Implementation

The application uses fixed-size two-dimensional string arrays to store up to 100 employee records. A parallel Boolean array tracks occupied entries.

Searching, grouping, salary aggregation, and sorting are implemented manually using loops and conditional logic. The sorting routine uses a selection-sort-style algorithm with an auxiliary array to track selected records, with quadratic time complexity in the number of employees. Sorted records are copied back into the original database while sequential position numbers are regenerated.

The budget check classifies a division as budget optimized when its highest individual salary is strictly less than half of its total payroll. This is a project-specific rule rather than a general financial standard.

## Build and Run

### Requirements

- A C++ compiler supporting C++11 or later (such as GCC).
- A terminal or command prompt.
- No third-party libraries are required.

From the project directory, assuming the source file is named `main.cpp`, compile using:

```bash
g++ -std=c++11 main.cpp -o employee_database -pthread
```

On Windows using Git Bash:

```bash
./employee_database.exe
```

On Linux or macOS:

```bash
./employee_database
```

Adjust the source filename in the build command if necessary.

## Main Menu

```text
1. Add people
2. Remove
3. Display
4. Export
5. Import
6. Find Highest Earner
7. Find Average Salary
8. Check Budget Optimization
9. Sort Database
0. Exit Database
```

Records are held in memory during execution. Select Export to save them to `database.txt` in the current working directory, and Import to load previously exported records. Export overwrites the existing file.

## Current Limitations and Future Improvements

- Fixed capacity of 100 employees; capacity and numeric input validation need further hardening.
- Employee records are stored as strings, requiring numeric conversions during analysis.
- Import handling needs stronger validation and replacement of existing records.
- Sorting is case-sensitive and uses a manually implemented quadratic algorithm.
- The sorting function is implemented; ensure the `SORT` case in `main()` calls `sortDatabase(People, occupied)` to enable it from the menu.

Future development could introduce typed employee structures, dynamic vectors, reusable validation functions, standard library algorithms, and automated tests.

## Skills Demonstrated

C++ programming, procedural design, array-based data structures, selection sort, searching, data aggregation, file I/O, console interface development, debugging, and input validation.

## Supplementary SQL Implementation

This repository also includes a relational SQL implementation of core employee database operations. It demonstrates how functionality originally implemented through custom C++ algorithms can be achieved using relational database management techniques.

The SQL implementation covers CRUD operations, aggregate functions, conditional expressions, data grouping, sorting, and window functions.

The C++ and SQL implementations are independent, allowing for a comparison between manual data management and relational database operations.
