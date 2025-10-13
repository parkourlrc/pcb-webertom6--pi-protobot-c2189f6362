# PROTOBOT : Autonomous Obstacle-Avoiding Car
The team (Florent Boxus, Alex Rousseau, Anes Skrijelj, Maxime Temoschenko, Tom Weber) designed and built Protobot, a mobile robot capable of navigating autonomously while avoiding obstacles and dead ends. The robot interprets sensor data to adapt its path dynamically, using a finite state machine and PI control loops to manage motor speed and direction. (see demo in [video folder](./video/) if not showing)

<p align="center">
    <video width="720" height="" controls>
        <source src="./video/demo_protobot.mp4" type="video/mp4">
    </video>
</p>

![protobot-demo](./video/demo_protobot.gif)


## Hardware

- PIC microcontroller for real-time decision-making

- Ultrasonic sensors to detect obstacles

- Speed encoders to measure wheel rotation

- Motor driver (L293D) to control movement

- LCD display to show system status

- Custom-designed PCB for compact and reliable hardware integration

## Embedded Software Development
- Programming in Assembly language for PIC microcontrollers

- Implementation of interrupt-driven architecture and round-robin scheduling

- Real-time control using PI controllers for motor speed regulation

## Control Systems & Algorithms
- Design of a finite state machine for navigation decisions

- Implementation of sequential sensor polling for reliable distance measurement

- Handling edge cases like sensor failure and timer overflow

## Project Management
- Planning and budgeting for components

- Risk assessment and mitigation strategies

- Collaboration and iterative design improvements