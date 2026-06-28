ENTRY(_start)

MEMORY
{
    FLASH (rx)  : ORIGIN = 0x00000000, LENGTH = 16K
    SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 2K
}

SECTIONS
{
    .text :
    {
        *(.text)
        *(.text.*)
    } > FLASH

    .data :
    {
        *(.data)
        *(.data.*)
    } > SRAM

    .bss :
    {
        *(.bss)
        *(.bss.*)
    } > SRAM
}