.global _Start
_Start:
    ldr x30, =stack_top	// setup stack
    mov sp, x30
    bl init
    b .
