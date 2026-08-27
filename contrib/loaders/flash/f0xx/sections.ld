OUTPUT_FORMAT("elf32-littlearm","elf32-bigarm", "elf32-littlearm")
OUTPUT_ARCH(arm)
ENTRY(_start)

SECTIONS
{
	.text :
	{
		*(.text*)
		*(.rodata*)
	} > RAM

	__etext = .;

	.data : AT (__etext)
	{
		__data_start__ = .;
		*(.data*)
	} > RAM

	.bss :
	{
		. = ALIGN(4);
		__bss_start__ = .;
		*(.bss*)
		*(COMMON)
		. = . + 0x100;
		. = ALIGN(4);
		sp_initial_value = .;
		__bss_end__ = .;
	} > RAM
}
