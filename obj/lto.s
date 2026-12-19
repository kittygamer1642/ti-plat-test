	.section	.text,"ax",@progbits
	.assume	ADL = 1
	.file	"llvm-link"
	.section	.text._SaveGame,"ax",@progbits
	.globl	_SaveGame                       ; -- Begin function SaveGame
	.type	_SaveGame,@function
_SaveGame:                              ; @SaveGame
; %bb.0:
	ld	hl, -13
	call	__frameset
	ld	hl, _.str.2
	ld	de, _.str.1.3
	ld	bc, (_current_level_idx)
	ld	(ix - 10), bc
	ld	bc, (_highest_level)
	ld	(ix - 7), bc
	ld	bc, (_deaths)
	ld	(ix - 4), bc
	ld	a, (_cubeColor)
	ld	(ix - 1), a
	push	de
	push	hl
	call	_ti_Open
	ld	e, a
	pop	hl
	pop	hl
	or	a, a
	jr	z, .LBB0_2
; %bb.1:
	ld	hl, 10
	ld	bc, 1
	push	de
	push	bc
	push	hl
	pea	ix - 10
	ld	(ix - 13), de
	call	_ti_Write
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, (ix - 13)
	push	hl
	ld	hl, 1
	push	hl
	call	_ti_SetArchiveStatus
	pop	hl
	pop	hl
	ld	hl, (ix - 13)
	push	hl
	call	_ti_Close
	pop	hl
	.local	.LBB0_2
.LBB0_2:
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end0
.Lfunc_end0:
	.size	_SaveGame, .Lfunc_end0-_SaveGame
                                        ; -- End function
	.section	.text._LoadGame,"ax",@progbits
	.globl	_LoadGame                       ; -- Begin function LoadGame
	.type	_LoadGame,@function
_LoadGame:                              ; @LoadGame
; %bb.0:
	ld	hl, -13
	call	__frameset
	ld	hl, _.str.2
	ld	de, _.str.2.4
	push	de
	push	hl
	call	_ti_Open
	ld	c, a
	pop	hl
	pop	hl
	or	a, a
	jr	nz, .LBB1_2
; %bb.1:
	ld	a, -16
	ld	de, 0
	ld	(_current_level_idx), de
	ld	(_score), de
	ld	(_deaths), de
	ld	(_cubeColor), a
	jr	.LBB1_4
	.local	.LBB1_2
.LBB1_2:
	ld	hl, 10
	ld	de, 1
	push	bc
	push	de
	push	hl
	pea	ix - 10
	ld	(ix - 13), bc
	call	_ti_Read
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, (ix - 13)
	push	hl
	call	_ti_Close
	pop	hl
	ld	de, (ix - 10)
	ld	(_current_level_idx), de
	ld	hl, (ix - 7)
	ld	(_highest_level), hl
	ld	hl, (ix - 4)
	ld	(_deaths), hl
	ld	a, (ix - 1)
	ld	(_cubeColor), a
	push	de
	pop	hl
	ld	bc, 1
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	jp	m, .LBB1_4
; %bb.3:
	ld	de, 0
	ld	(_current_level_idx), de
	.local	.LBB1_4
.LBB1_4:
	push	de
	call	_LoadLevel
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end1
.Lfunc_end1:
	.size	_LoadGame, .Lfunc_end1-_LoadGame
                                        ; -- End function
	.section	.text._LoadLevel,"ax",@progbits
	.globl	_LoadLevel                      ; -- Begin function LoadLevel
	.type	_LoadLevel,@function
_LoadLevel:                             ; @LoadLevel
; %bb.0:
	ld	hl, -3
	call	__frameset
	ld	hl, (ix + 6)
	add	hl, bc
	or	a, a
	sbc	hl, bc
	jr	nz, .LBB2_4
; %bb.1:
	or	a, a
	sbc	hl, hl
	ld	bc, _game_levels
	ld	de, 50
	ld	iy, _active_object_count
	ld	(_current_level_idx), hl
	ld	(_active_level), bc
	ld	(_player), de
	ld	(_player+3), de
	ex	de, hl
	ld	hl, _.str.1
	ld	(_caption), hl
	ld.sis	hl, 8
	ld	(iy), l
	ld	(iy + 1), h
	ld	bc, 288
	.local	.LBB2_2
.LBB2_2:                                ; =>This Inner Loop Header: Depth=1
	push	de
	pop	hl
	or	a, a
	sbc	hl, bc
	jr	z, .LBB2_4
; %bb.3:                                ;   in Loop: Header=BB2_2 Depth=1
	ld	iy, _active_objects
	add	iy, de
	ld	hl, _level_0_objects
	add	hl, de
	ld	(ix - 3), de
	lea	de, iy + 0
	push	bc
	pop	iy
	ld	bc, 36
	ldir
	lea	bc, iy + 0
	ld	hl, (ix - 3)
	ld	de, 36
	add	hl, de
	ex	de, hl
	jr	.LBB2_2
	.local	.LBB2_4
.LBB2_4:                                ; %.loopexit
	pop	hl
	pop	ix
	ret
	.local	.Lfunc_end2
.Lfunc_end2:
	.size	_LoadLevel, .Lfunc_end2-_LoadLevel
                                        ; -- End function
	.section	.text._RectInit,"ax",@progbits
	.globl	_RectInit                       ; -- Begin function RectInit
	.type	_RectInit,@function
_RectInit:                              ; @RectInit
; %bb.0:
	call	__frameset0
	ld	iy, (ix + 6)
	ld	hl, (ix + 9)
	ld	de, (ix + 12)
	ld	bc, (ix + 15)
	ld	(iy), hl
	ld	(iy + 3), de
	ld	(iy + 6), bc
	ld	hl, (ix + 18)
	ld	(iy + 9), hl
	pop	ix
	ret
	.local	.Lfunc_end3
.Lfunc_end3:
	.size	_RectInit, .Lfunc_end3-_RectInit
                                        ; -- End function
	.section	.text._SetRectPos,"ax",@progbits
	.globl	_SetRectPos                     ; -- Begin function SetRectPos
	.type	_SetRectPos,@function
_SetRectPos:                            ; @SetRectPos
; %bb.0:
	call	__frameset0
	ld	iy, (ix + 6)
	ld	hl, (ix + 9)
	ld	de, (ix + 12)
	ld	(iy), hl
	ld	(iy + 3), de
	pop	ix
	ret
	.local	.Lfunc_end4
.Lfunc_end4:
	.size	_SetRectPos, .Lfunc_end4-_SetRectPos
                                        ; -- End function
	.section	.text._ChangeRectPos,"ax",@progbits
	.globl	_ChangeRectPos                  ; -- Begin function ChangeRectPos
	.type	_ChangeRectPos,@function
_ChangeRectPos:                         ; @ChangeRectPos
; %bb.0:
	call	__frameset0
	ld	iy, (ix + 6)
	ld	bc, (ix + 9)
	ld	de, (ix + 12)
	ld	hl, (iy)
	add	hl, bc
	ld	(iy), hl
	ld	hl, (iy + 3)
	add	hl, de
	ld	(iy + 3), hl
	pop	ix
	ret
	.local	.Lfunc_end5
.Lfunc_end5:
	.size	_ChangeRectPos, .Lfunc_end5-_ChangeRectPos
                                        ; -- End function
	.section	.text._DrawRect,"ax",@progbits
	.globl	_DrawRect                       ; -- Begin function DrawRect
	.type	_DrawRect,@function
_DrawRect:                              ; @DrawRect
; %bb.0:
	ld	hl, -3
	call	__frameset
	ld	a, (ix + 9)
	ld	l, a
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	iy, (ix + 6)
	ld	hl, (iy)
	ld	(ix - 3), hl
	ld	de, (iy + 3)
	ld	bc, (iy + 6)
	ld	hl, (iy + 9)
	push	hl
	push	bc
	push	de
	ld	hl, (ix - 3)
	push	hl
	call	_gfx_FillRectangle
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end6
.Lfunc_end6:
	.size	_DrawRect, .Lfunc_end6-_DrawRect
                                        ; -- End function
	.section	.text._DrawOutlineRect,"ax",@progbits
	.globl	_DrawOutlineRect                ; -- Begin function DrawOutlineRect
	.type	_DrawOutlineRect,@function
_DrawOutlineRect:                       ; @DrawOutlineRect
; %bb.0:
	ld	hl, -3
	call	__frameset
	ld	a, (ix + 9)
	ld	l, a
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	iy, (ix + 6)
	ld	hl, (iy)
	ld	(ix - 3), hl
	ld	de, (iy + 3)
	ld	bc, (iy + 6)
	ld	hl, (iy + 9)
	push	hl
	push	bc
	push	de
	ld	hl, (ix - 3)
	push	hl
	call	_gfx_Rectangle
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end7
.Lfunc_end7:
	.size	_DrawOutlineRect, .Lfunc_end7-_DrawOutlineRect
                                        ; -- End function
	.section	.text._rectCollision,"ax",@progbits
	.globl	_rectCollision                  ; -- Begin function rectCollision
	.type	_rectCollision,@function
_rectCollision:                         ; @rectCollision
; %bb.0:
	ld	hl, -3
	call	__frameset
	ld	iy, (ix + 6)
	ld	hl, (ix + 9)
	xor	a, a
	ld	bc, (hl)
	ld	de, (iy)
	ld	hl, (iy + 6)
	ld	(ix - 3), de
	add	hl, de
	ex	de, hl
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB8_6
; %bb.1:
	ld	iy, (ix + 9)
	ld	hl, (iy + 6)
	add	hl, bc
	ex	de, hl
	ld	hl, (ix - 3)
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB8_6
; %bb.2:
	ld	bc, (iy + 3)
	ld	hl, (ix + 6)
	push	hl
	pop	iy
	ld	de, (iy + 3)
	ld	hl, (iy + 9)
	ld	(ix - 3), de
	add	hl, de
	ex	de, hl
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB8_6
; %bb.3:
	ld	iy, (ix + 9)
	ld	hl, (iy + 9)
	add	hl, bc
	ex	de, hl
	ld	hl, (ix - 3)
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	m, .LBB8_5
; %bb.4:
	ld	a, 0
	jr	.LBB8_6
	.local	.LBB8_5
.LBB8_5:
	ld	a, -1
	.local	.LBB8_6
.LBB8_6:
	pop	hl
	pop	ix
	ret
	.local	.Lfunc_end8
.Lfunc_end8:
	.size	_rectCollision, .Lfunc_end8-_rectCollision
                                        ; -- End function
	.section	.text._InitMenuItem,"ax",@progbits
	.globl	_InitMenuItem                   ; -- Begin function InitMenuItem
	.type	_InitMenuItem,@function
_InitMenuItem:                          ; @InitMenuItem
; %bb.0:
	call	__frameset0
	ld	iy, (ix + 6)
	ld	hl, (ix + 9)
	ld	de, (ix + 12)
	ld	a, (ix + 15)
	ld	(iy), hl
	ld	(iy + 3), de
	ld	(iy + 6), a
	pop	ix
	ret
	.local	.Lfunc_end9
.Lfunc_end9:
	.size	_InitMenuItem, .Lfunc_end9-_InitMenuItem
                                        ; -- End function
	.section	.text._DrawMenuItems,"ax",@progbits
	.globl	_DrawMenuItems                  ; -- Begin function DrawMenuItems
	.type	_DrawMenuItems,@function
_DrawMenuItems:                         ; @DrawMenuItems
; %bb.0:
	ld	hl, -19
	call	__frameset
	ld	iy, (ix + 6)
	ld	hl, (ix + 9)
	ld	(ix - 9), hl
	ld	hl, (ix + 12)
	ld	(ix - 3), hl
	ld	bc, (ix + 15)
	ld	a, (ix + 18)
	ld	(ix - 10), a
	ld	de, 1
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	dec	de
	call	pe, __setflag
	jp	p, .LBB10_5
; %bb.1:
	push	de
	pop	bc
	jr	.LBB10_5
	.local	.LBB10_2
.LBB10_2:                               ;   in Loop: Header=BB10_5 Depth=1
	ld	(ix - 13), bc
	ex	de, hl
	ld	de, (_selected)
	ld	(ix - 16), hl
	or	a, a
	sbc	hl, de
	ld	l, (ix - 10)                    ; 1-byte Folded Reload
	jr	z, .LBB10_4
; %bb.3:                                ;   in Loop: Header=BB10_5 Depth=1
	ld	a, -1
	ld	l, a
	.local	.LBB10_4
.LBB10_4:                               ;   in Loop: Header=BB10_5 Depth=1
	ld	de, (iy)
	ld	(ix - 19), de
	push	hl
	ld	(ix - 6), iy
	call	_gfx_SetTextBGColor
	pop	hl
	ld	hl, (ix - 19)
	ld	hl, (hl)
	ld	de, (ix - 3)
	push	de
	ld	de, (ix - 9)
	push	de
	push	hl
	call	_gfx_PrintStringXY
	ld	iy, (ix - 6)
	pop	hl
	pop	hl
	pop	hl
	ld	de, 24
	ld	hl, (ix - 3)
	add	hl, de
	ld	(ix - 3), hl
	ld	de, (ix - 16)
	inc	de
	lea	iy, iy + 3
	ld	bc, (ix - 13)
	.local	.LBB10_5
.LBB10_5:                               ; =>This Inner Loop Header: Depth=1
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	jr	nz, .LBB10_2
; %bb.6:
	ld	(ix + 6), -1
	ld	sp, ix
	pop	ix
	jp	_gfx_SetTextBGColor
	.local	.Lfunc_end10
.Lfunc_end10:
	.size	_DrawMenuItems, .Lfunc_end10-_DrawMenuItems
                                        ; -- End function
	.section	.text._DrawLevelObjects,"ax",@progbits
	.globl	_DrawLevelObjects               ; -- Begin function DrawLevelObjects
	.type	_DrawLevelObjects,@function
_DrawLevelObjects:                      ; @DrawLevelObjects
; %bb.0:
	ld	hl, -18
	call	__frameset
	ld	hl, _active_object_count
	ld	de, _cached_h
	ld	(ix - 3), de
	ld	de, _cached_w
	ld	(ix - 6), de
	ld	de, _cached_y
	ld	(ix - 9), de
	ld	de, _cached_x
	ld	(ix - 12), de
	ld	de, _active_objects+7
	ld	(ix - 15), de
	ld	bc, 0
	ld	hl, (hl)
	push	bc
	pop	iy
	.local	.LBB11_1
.LBB11_1:                               ; =>This Inner Loop Header: Depth=1
	push	hl
	pop	de
	ld	c, l
	ld	b, h
	lea	hl, iy + 0
	or	a, a
	sbc	hl, bc
	jp	nc, .LBB11_5
; %bb.2:                                ;   in Loop: Header=BB11_1 Depth=1
	ld	hl, _object_active
	lea	bc, iy + 0
	add	hl, bc
	bit	0, (hl)
	jr	z, .LBB11_4
; %bb.3:                                ;   in Loop: Header=BB11_1 Depth=1
	ld	hl, (ix - 15)
	ld	a, (hl)
	ld	l, a
	push	hl
	ld	(ix - 18), bc
	call	_gfx_SetColor
	pop	hl
	ld	hl, (ix - 12)
	ld	iy, (hl)
	ld	hl, (ix - 9)
	ld	de, (hl)
	ld	hl, (ix - 6)
	ld	bc, (hl)
	ld	hl, (ix - 3)
	ld	hl, (hl)
	push	hl
	push	bc
	push	de
	push	iy
	call	_gfx_FillRectangle
	ld	bc, (ix - 18)
	ld	iy, _active_object_count
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	de, (iy)
	.local	.LBB11_4
.LBB11_4:                               ;   in Loop: Header=BB11_1 Depth=1
	inc	bc
	ld	iy, (ix - 15)
	lea	iy, iy + 36
	ld	(ix - 15), iy
	ld	iy, (ix - 12)
	lea	iy, iy + 3
	ld	(ix - 12), iy
	ld	iy, (ix - 9)
	lea	iy, iy + 3
	ld	(ix - 9), iy
	ld	iy, (ix - 6)
	lea	iy, iy + 3
	ld	(ix - 6), iy
	ld	iy, (ix - 3)
	lea	iy, iy + 3
	ld	(ix - 3), iy
	push	bc
	pop	iy
	ld	bc, 0
	ex	de, hl
	jp	.LBB11_1
	.local	.LBB11_5
.LBB11_5:
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end11
.Lfunc_end11:
	.size	_DrawLevelObjects, .Lfunc_end11-_DrawLevelObjects
                                        ; -- End function
	.section	.text._checkSolidCollision,"ax",@progbits
	.globl	_checkSolidCollision            ; -- Begin function checkSolidCollision
	.type	_checkSolidCollision,@function
_checkSolidCollision:                   ; @checkSolidCollision
; %bb.0:
	ld	hl, -39
	call	__frameset
	ld	hl, _active_object_count
	ld	de, _cached_h
	ld	(ix - 18), de
	ld	de, _cached_w
	ld	(ix - 21), de
	ld	de, _cached_y
	ld	(ix - 24), de
	ld	de, _cached_x
	ld	(ix - 27), de
	ld	de, _active_objects
	ld	(ix - 15), de
	ld	de, 0
	ld	hl, (hl)
	ld	bc, 0
	ld	c, l
	ld	b, h
	.local	.LBB12_1
.LBB12_1:                               ; =>This Inner Loop Header: Depth=1
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	jp	z, .LBB12_7
; %bb.2:                                ;   in Loop: Header=BB12_1 Depth=1
	ld	hl, _object_active
	add	hl, de
	bit	0, (hl)
	jr	z, .LBB12_6
; %bb.3:                                ;   in Loop: Header=BB12_1 Depth=1
	ld	hl, (ix - 15)
	ld	a, (hl)
	or	a, a
	jr	nz, .LBB12_6
; %bb.4:                                ;   in Loop: Header=BB12_1 Depth=1
	ld	(ix - 33), bc
	ld	(ix - 30), de
	ld	hl, (ix - 27)
	ld	hl, (hl)
	ld	(ix - 36), hl
	ld	hl, (ix - 24)
	ld	de, (hl)
	ld	hl, (ix - 21)
	ld	bc, (hl)
	ld	hl, (ix - 18)
	ld	hl, (hl)
	ld	(ix - 39), hl
	ld	hl, (ix - 36)
	ld	(ix - 12), hl
	ld	(ix - 9), de
	ld	(ix - 6), bc
	ld	hl, (ix - 39)
	ld	(ix - 3), hl
	pea	ix - 12
	ld	hl, _player
	push	hl
	call	_rectCollision
	pop	hl
	pop	hl
	bit	0, a
	jp	nz, .LBB12_9
; %bb.5:                                ;   in Loop: Header=BB12_1 Depth=1
	ld	de, (ix - 30)
	ld	bc, (ix - 33)
	.local	.LBB12_6
.LBB12_6:                               ;   in Loop: Header=BB12_1 Depth=1
	inc	de
	ld	iy, (ix - 15)
	lea	iy, iy + 36
	ld	(ix - 15), iy
	ld	iy, (ix - 27)
	lea	iy, iy + 3
	ld	(ix - 27), iy
	ld	iy, (ix - 24)
	lea	iy, iy + 3
	ld	(ix - 24), iy
	ld	iy, (ix - 21)
	lea	iy, iy + 3
	ld	(ix - 21), iy
	ld	iy, (ix - 18)
	lea	iy, iy + 3
	ld	(ix - 18), iy
	jp	.LBB12_1
	.local	.LBB12_7
.LBB12_7:
	push	bc
	pop	hl
	.local	.LBB12_8
.LBB12_8:                               ; %.loopexit
	or	a, a
	sbc	hl, bc
                                        ; kill: def $a killed $a
	sbc	a, a
	ld	sp, ix
	pop	ix
	ret
	.local	.LBB12_9
.LBB12_9:
	ld	hl, (ix - 30)
	ld	(_collision), hl
	ld	bc, (ix - 33)
	jp	.LBB12_8
	.local	.Lfunc_end12
.Lfunc_end12:
	.size	_checkSolidCollision, .Lfunc_end12-_checkSolidCollision
                                        ; -- End function
	.section	.text._checkObjectCollisions,"ax",@progbits
	.globl	_checkObjectCollisions          ; -- Begin function checkObjectCollisions
	.type	_checkObjectCollisions,@function
_checkObjectCollisions:                 ; @checkObjectCollisions
; %bb.0:
	ld	hl, -39
	call	__frameset
	ld	hl, _active_object_count
	ld	de, _active_objects+4
	ld	(ix - 24), de
	ld	de, _cached_h
	ld	(ix - 15), de
	ld	de, _cached_w
	ld	(ix - 18), de
	ld	bc, _cached_y
	ld	de, _cached_x
	ld	(ix - 21), de
	ld	iy, _object_active
	ld	hl, (hl)
	ld	de, 0
	ld	e, l
	ld	d, h
	.local	.LBB13_1
.LBB13_1:                               ; =>This Inner Loop Header: Depth=1
	sbc	hl, hl
	adc	hl, de
	jp	z, .LBB13_16
; %bb.2:                                ;   in Loop: Header=BB13_1 Depth=1
	ld	(ix - 30), de
	bit	0, (iy)
	jr	z, .LBB13_8
; %bb.3:                                ;   in Loop: Header=BB13_1 Depth=1
	ld	(ix - 27), iy
	ld	hl, (ix - 21)
	ld	hl, (hl)
	ld	(ix - 33), hl
	push	bc
	pop	hl
	ld	(ix - 39), hl
	ld	de, (hl)
	ld	hl, (ix - 18)
	ld	hl, (hl)
	ld	(ix - 36), hl
	ld	hl, (ix - 15)
	ld	bc, (hl)
	ld	hl, (ix - 33)
	ld	(ix - 12), hl
	ld	(ix - 9), de
	ld	hl, (ix - 36)
	ld	(ix - 6), hl
	ld	(ix - 3), bc
	pea	ix - 12
	ld	hl, _player
	push	hl
	call	_rectCollision
	ld.sis	de, 0
	pop	hl
	pop	hl
	bit	0, a
	jr	z, .LBB13_7
; %bb.4:                                ;   in Loop: Header=BB13_1 Depth=1
	ld	iy, (ix - 24)
	ld	a, (iy - 4)
	cp	a, 1
	jr	z, .LBB13_9
; %bb.5:                                ;   in Loop: Header=BB13_1 Depth=1
	cp	a, 2
	jr	z, .LBB13_10
; %bb.6:                                ;   in Loop: Header=BB13_1 Depth=1
	cp	a, 3
	jr	z, .LBB13_11
	.local	.LBB13_7
.LBB13_7:                               ;   in Loop: Header=BB13_1 Depth=1
	ld	bc, (ix - 39)
	ld	iy, (ix - 27)
	.local	.LBB13_8
.LBB13_8:                               ;   in Loop: Header=BB13_1 Depth=1
	inc	iy
	ld	(ix - 27), iy
	ld	iy, (ix - 21)
	lea	iy, iy + 3
	ld	(ix - 21), iy
	push	bc
	pop	iy
	lea	iy, iy + 3
	lea	bc, iy + 0
	ld	iy, (ix - 18)
	lea	iy, iy + 3
	ld	(ix - 18), iy
	ld	iy, (ix - 15)
	lea	iy, iy + 3
	ld	(ix - 15), iy
	ld	iy, (ix - 24)
	lea	iy, iy + 36
	ld	(ix - 24), iy
	ld	iy, (ix - 27)
	ld	de, (ix - 30)
	dec	de
	jp	.LBB13_1
	.local	.LBB13_9
.LBB13_9:
	call	_killPlayer
	jr	.LBB13_16
	.local	.LBB13_10
.LBB13_10:
	ld	hl, (ix - 24)
	ld	(hl), e
	inc	hl
	ld	(hl), d
	ld	hl, (_score)
	inc	hl
	ld	(_score), hl
	jr	.LBB13_16
	.local	.LBB13_11
.LBB13_11:
	ld	de, (_current_level_idx)
	ld	bc, 0
	push	de
	pop	hl
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	jp	p, .LBB13_13
; %bb.12:
	push	de
	pop	bc
	inc	bc
	ld	(_current_level_idx), bc
	ld	iy, (_highest_level)
	ex	de, hl
	lea	de, iy + 0
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB13_14
	jr	.LBB13_15
	.local	.LBB13_13
.LBB13_13:
	push	de
	pop	bc
	.local	.LBB13_14
.LBB13_14:
	ld	(_highest_level), bc
	.local	.LBB13_15
.LBB13_15:
	or	a, a
	sbc	hl, hl
	ld	(_gameTimer), hl
	push	bc
	call	_LoadLevel
	pop	hl
	.local	.LBB13_16
.LBB13_16:                              ; %.loopexit
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end13
.Lfunc_end13:
	.size	_checkObjectCollisions, .Lfunc_end13-_checkObjectCollisions
                                        ; -- End function
	.section	.text._killPlayer,"ax",@progbits
	.globl	_killPlayer                     ; -- Begin function killPlayer
	.type	_killPlayer,@function
_killPlayer:                            ; @killPlayer
; %bb.0:
	ld	de, 0
	ld	(_score), de
	ld	iy, (_active_level)
	lea	hl, iy + 0
	add	hl, bc
	or	a, a
	sbc	hl, bc
	jr	nz, .LBB14_2
; %bb.1:
	ld	hl, 50
	push	hl
	pop	bc
	jr	.LBB14_3
	.local	.LBB14_2
.LBB14_2:
	ld	bc, (iy + 3)
	ld	a, (iy + 6)
	call	__ftol
	push	bc
	pop	hl
	ld	bc, (iy + 7)
	ld	a, (iy + 10)
	call	__ftol
	.local	.LBB14_3
.LBB14_3:
	ld	(_player), hl
	ld	(_player+3), bc
	ld	(_gameTimer), de
	ld	hl, (_deaths)
	inc	hl
	ld	(_deaths), hl
	ret
	.local	.Lfunc_end14
.Lfunc_end14:
	.size	_killPlayer, .Lfunc_end14-_killPlayer
                                        ; -- End function
	.section	.text._UpdateObjects,"ax",@progbits
	.globl	_UpdateObjects                  ; -- Begin function UpdateObjects
	.type	_UpdateObjects,@function
_UpdateObjects:                         ; @UpdateObjects
; %bb.0:
	ld	hl, -73
	call	__frameset
	ld	hl, _active_object_count
	ld	bc, 36
	ld	de, _cached_y
	ld	(ix - 12), de
	ld	de, _cached_x
	ld	(ix - 15), de
	ld	de, _cycle
	ld	(ix - 24), de
	ld	de, _cached_y_vel
	ld	(ix - 6), de
	ld	de, _cached_x_vel
	ld	(ix - 9), de
	ld	de, _object_active
	ld	(ix - 27), de
	ld	de, _cached_w
	ld	(ix - 18), de
	ld	de, _cached_h
	ld	(ix - 21), de
	ld	de, (hl)
	or	a, a
	sbc	hl, hl
	ld	l, e
	ld	h, d
	ld	de, (_gameTimer)
	ld	(ix - 30), de
	call	__imulu
	push	hl
	pop	iy
	ld	de, 0
	.local	.LBB15_1
.LBB15_1:                               ; =>This Inner Loop Header: Depth=1
	lea	hl, iy + 0
	or	a, a
	sbc	hl, de
	jp	z, .LBB15_14
; %bb.2:                                ;   in Loop: Header=BB15_1 Depth=1
	ld	(ix - 36), iy
	ld	iy, _active_objects
	ld	(ix - 33), de
	add	iy, de
	ld	hl, (iy + 2)
	ld	bc, 0
	ld	c, l
	ld	b, h
	ld	hl, (ix - 30)
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	ld	a, 0
	jp	m, .LBB15_13
; %bb.3:                                ;   in Loop: Header=BB15_1 Depth=1
	ld	hl, (iy + 4)
	ld	iy, 0
	ex	de, hl
	ld	iyl, e
	ld	iyh, d
	ex	de, hl
	lea	hl, iy + 0
	or	a, a
	sbc	hl, bc
	ld	(ix - 39), hl
	ld	de, 1
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	m, .LBB15_13
; %bb.4:                                ;   in Loop: Header=BB15_1 Depth=1
	ld	(ix - 68), iy
	ld	(ix - 52), bc
	ld	hl, _active_objects
	push	hl
	pop	iy
	ld	de, (ix - 33)
	add	iy, de
	ld	(ix - 42), iy
	ld	bc, (iy + 22)
	ld	hl, (iy + 8)
	ld	e, (iy + 11)
	ld	a, (iy + 25)
	ld	(ix - 59), hl
	ld	(ix - 60), e                    ; 1-byte Folded Spill
	call	__fsub
	ld	(ix - 49), bc
	ld	d, a
	or	a, a
	sbc	hl, hl
	ld	a, l
	ld	bc, (ix - 39)
	call	__ultof
	push	bc
	pop	hl
	ld	(ix - 45), hl
	ld	e, a
	ld	(ix - 46), e
	ld	bc, (ix - 49)
	ld	(ix - 65), d                    ; 1-byte Folded Spill
	ld	a, d
	call	__fdiv
	ld	iy, (ix - 9)
	ld	(ix - 72), bc
	ld	(iy), bc
	ld	(ix - 69), a                    ; 1-byte Folded Spill
	ld	(iy + 3), a
	ld	iy, (ix - 42)
	ld	bc, (iy + 26)
	ld	hl, (iy + 12)
	ld	e, (iy + 15)
	ld	a, (iy + 29)
	ld	(ix - 55), hl
	ld	(ix - 56), e                    ; 1-byte Folded Spill
	call	__fsub
	ld	(ix - 63), bc
	ld	(ix - 64), a                    ; 1-byte Folded Spill
	ld	hl, (ix - 45)
	ld	e, (ix - 46)                    ; 1-byte Folded Reload
	call	__fdiv
	ld	iy, (ix - 6)
	lea	hl, iy + 0
	ld	(hl), bc
	ld	(iy + 3), a
	ld	iy, (ix - 42)
	bit	0, (iy + 6)
	jr	z, .LBB15_10
; %bb.5:                                ;   in Loop: Header=BB15_1 Depth=1
	ld	(ix - 73), a                    ; 1-byte Folded Spill
	ld	(ix - 68), bc
	ld	a, (ix - 69)                    ; 1-byte Folded Reload
	ld	iy, (ix - 39)
	add	iy, iy
	ld	hl, (ix - 30)
	ld	de, (ix - 52)
	or	a, a
	sbc	hl, de
	lea	bc, iy + 0
	call	__irems
	push	hl
	pop	bc
	ld	de, 0
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	lea	hl, iy + 0
	jp	m, .LBB15_7
; %bb.6:                                ;   in Loop: Header=BB15_1 Depth=1
	or	a, a
	sbc	hl, hl
	.local	.LBB15_7
.LBB15_7:                               ;   in Loop: Header=BB15_1 Depth=1
	add	hl, bc
	ex	de, hl
	ld	hl, (ix - 39)
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB15_9
; %bb.8:                                ;   in Loop: Header=BB15_1 Depth=1
	lea	hl, iy + 0
	or	a, a
	sbc	hl, de
	ex	de, hl
	ld	bc, (ix - 72)
	call	__fneg
	ld	iy, (ix - 9)
	ld	(iy), bc
	ld	(iy + 3), a
	ld	bc, (ix - 68)
	ld	a, (ix - 73)                    ; 1-byte Folded Reload
	call	__fneg
	ld	iy, (ix - 6)
	ld	(iy), bc
	ld	(iy + 3), a
	.local	.LBB15_9
.LBB15_9:                               ;   in Loop: Header=BB15_1 Depth=1
	ld	hl, (ix - 24)
	ld	(hl), de
	jr	.LBB15_12
	.local	.LBB15_10
.LBB15_10:                              ;   in Loop: Header=BB15_1 Depth=1
	ld	hl, (ix - 68)
	ld	de, (ix - 30)
	or	a, a
	sbc	hl, de
	ld	a, 0
	ld	de, (ix - 52)
	jp	c, .LBB15_13
; %bb.11:                               ;   in Loop: Header=BB15_1 Depth=1
	ld	hl, (ix - 30)
	or	a, a
	sbc	hl, de
	ex	de, hl
	.local	.LBB15_12
.LBB15_12:                              ;   in Loop: Header=BB15_1 Depth=1
	ld	(ix - 52), de
	ld	(ix - 3), de
	ld	a, (ix - 1)
	rlc	a
	sbc	a, a
	push	de
	pop	bc
	call	__ltof
	push	bc
	pop	hl
	ld	(ix - 68), hl
	ld	e, a
	ld	(ix - 69), e
	ld	bc, (ix - 49)
	ld	a, (ix - 65)                    ; 1-byte Folded Reload
	call	__fmul
	ld	iy, (ix - 45)
	lea	hl, iy + 0
	ld	d, (ix - 46)                    ; 1-byte Folded Reload
	ld	e, d
	call	__fdiv
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (ix - 59)
	ld	a, (ix - 60)                    ; 1-byte Folded Reload
	call	__fadd
	call	__ftol
	ld	hl, (ix - 15)
	ld	(hl), bc
	ld	bc, (ix - 63)
	ld	a, (ix - 64)                    ; 1-byte Folded Reload
	ld	hl, (ix - 68)
	ld	e, (ix - 69)                    ; 1-byte Folded Reload
	call	__fmul
	lea	hl, iy + 0
	ld	e, d
	call	__fdiv
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (ix - 55)
	ld	a, (ix - 56)                    ; 1-byte Folded Reload
	call	__fadd
	call	__ftol
	ld	hl, (ix - 12)
	ld	(hl), bc
	ld	iy, (ix - 42)
	ld	de, (iy + 16)
	ld	hl, (iy + 30)
	or	a, a
	sbc	hl, de
	ld	bc, (ix - 52)
	call	__imulu
	ld	bc, (ix - 39)
	call	__idivs
	add	hl, de
	ld	iy, (ix - 18)
	ld	(iy), hl
	ld	iy, (ix - 42)
	ld	de, (iy + 19)
	ld	hl, (iy + 33)
	or	a, a
	sbc	hl, de
	ld	bc, (ix - 52)
	call	__imulu
	ld	bc, (ix - 39)
	call	__idivs
	add	hl, de
	ld	iy, (ix - 21)
	ld	(iy), hl
	ld	a, 1
	.local	.LBB15_13
.LBB15_13:                              ;   in Loop: Header=BB15_1 Depth=1
	ld	hl, (ix - 27)
	ld	(hl), a
	ld	iy, (ix - 33)
	ld	de, 36
	add	iy, de
	lea	de, iy + 0
	ld	iy, (ix - 21)
	lea	iy, iy + 3
	ld	(ix - 21), iy
	ld	iy, (ix - 18)
	lea	iy, iy + 3
	ld	(ix - 18), iy
	inc	hl
	ld	(ix - 27), hl
	ld	iy, (ix - 9)
	lea	iy, iy + 4
	ld	(ix - 9), iy
	ld	iy, (ix - 6)
	lea	iy, iy + 4
	ld	(ix - 6), iy
	ld	iy, (ix - 24)
	lea	iy, iy + 3
	ld	(ix - 24), iy
	ld	iy, (ix - 15)
	lea	iy, iy + 3
	ld	(ix - 15), iy
	ld	iy, (ix - 12)
	lea	iy, iy + 3
	ld	(ix - 12), iy
	ld	iy, (ix - 36)
	jp	.LBB15_1
	.local	.LBB15_14
.LBB15_14:
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end15
.Lfunc_end15:
	.size	_UpdateObjects, .Lfunc_end15-_UpdateObjects
                                        ; -- End function
	.section	.text._main,"ax",@progbits
	.globl	_main                           ; -- Begin function main
	.type	_main,@function
_main:                                  ; @main
; %bb.0:
	ld	hl, -52
	call	__frameset
	ld	hl, 50
	ld	de, 10
	lea	bc, ix - 20
	ld	(ix - 43), bc
	lea	bc, ix - 40
	ld	(ix - 46), bc
	ld	(_player), hl
	ld	(_player+3), hl
	ld	(_player+6), de
	ld	(_player+9), de
	call	_gfx_Begin
	ld	hl, 39
	push	hl
	call	_gfx_SetDefaultPalette
	pop	hl
	ld.sis	hl, 992
	ld	iy, -1899976
	ld	(iy), l
	ld	(iy + 1), h
	ld.sis	hl, 11627
	ld	iy, -1899886
	ld	(iy), l
	ld	(iy + 1), h
	ld	a, -34
	ld	(_white), a
	ld	hl, 1
	push	hl
	call	_gfx_SetDraw
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_LoadLevel
	pop	hl
	ld	iy, _playerVelY
	lea	hl, iy + 3
	ld	(ix - 49), hl
	ld	iy, _playerVelX
	lea	hl, iy + 3
	ld	(ix - 52), hl
	.local	.LBB16_1
.LBB16_1:                               ; =>This Inner Loop Header: Depth=1
	ld	hl, -720878
	push	de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, e
	ld	h, d
	pop	de
	ld	a, l
	bit	5, a
	jp	nz, .LBB16_3
; %bb.2:                                ;   in Loop: Header=BB16_1 Depth=1
	ld	hl, -720876
	push	de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, e
	ld	h, d
	pop	de
	ld	e, -128
	ld	a, l
	and	a, e
	ld	l, a
	or	a, a
	call	nz, _killPlayer
	call	_playerControls
	call	_tryMove
	ld	bc, (_playerVelY)
	ld	hl, (ix - 49)
	ld	a, (hl)
	ld	hl, -3355443
	ld	e, -67
	call	__fadd
	ld	(_playerVelY), bc
	ld	(_playerVelY+3), a
	ld	bc, (_playerVelX)
	ld	hl, (ix - 52)
	ld	a, (hl)
	ld	hl, 6710886
	ld	e, 63
	call	__fmul
	ld	(_playerVelX), bc
	ld	(_playerVelX+3), a
	ld	hl, (_player+3)
	ld	de, 251
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	call	p, _killPlayer
	call	_UpdateObjects
	call	_checkObjectCollisions
	ld	hl, 73
	push	hl
	call	_gfx_FillScreen
	pop	hl
	call	_DrawLevelObjects
	ld	a, (_cubeColor)
	ld	l, a
	push	hl
	ld	hl, _player
	push	hl
	call	_DrawRect
	pop	hl
	pop	hl
	ld	a, (_white)
	ld	l, a
	push	hl
	ld	hl, _player
	push	hl
	call	_DrawOutlineRect
	pop	hl
	pop	hl
	ld	hl, 1
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	ld	a, (_white)
	ld	l, a
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, (_playerVelX)
	ld	a, (_playerVelX+3)
	ld	e, a
	push	de
	push	hl
	ld	hl, _.str.3
	push	hl
	ld	hl, (ix - 43)
	push	hl
	call	_sprintf
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 10
	push	hl
	push	hl
	ld	hl, (ix - 43)
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	hl, (_playerVelY)
	ld	a, (_playerVelY+3)
	ld	e, a
	push	de
	push	hl
	ld	hl, _.str.4
	push	hl
	ld	hl, (ix - 46)
	push	hl
	call	_sprintf
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 20
	push	hl
	ld	hl, 10
	push	hl
	ld	hl, (ix - 46)
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 30
	push	hl
	ld	hl, 10
	push	hl
	ld	hl, _.str.5
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	a, (_onFloor)
	or	a, a
	sbc	hl, hl
	ld	l, a
	ld	de, 1
	push	de
	push	hl
	call	_gfx_PrintUInt
	pop	hl
	pop	hl
	call	_gfx_SwapDraw
	ld	hl, (_gameTimer)
	inc	hl
	ld	(_gameTimer), hl
	jp	.LBB16_1
	.local	.LBB16_3
.LBB16_3:
	call	_gfx_End
	or	a, a
	sbc	hl, hl
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end16
.Lfunc_end16:
	.size	_main, .Lfunc_end16-_main
                                        ; -- End function
	.section	.text._playerControls,"ax",@progbits
	.globl	_playerControls                 ; -- Begin function playerControls
	.type	_playerControls,@function
_playerControls:                        ; @playerControls
; %bb.0:
	call	_kb_Scan
	ld	iy, -720866
	ld	l, (iy)
	ld	h, (iy + 1)
	ld	a, l
	bit	1, a
	jr	z, .LBB17_3
; %bb.1:
	ld	a, (_allowX)
	bit	0, a
	jr	z, .LBB17_3
; %bb.2:
	ld	a, -65
	ld	hl, -8388608
	ld	(_playerVelX), hl
	ld	(_playerVelX+3), a
	.local	.LBB17_3
.LBB17_3:
	ld	l, (iy)
	ld	h, (iy + 1)
	ld	a, l
	bit	2, a
	jr	z, .LBB17_6
; %bb.4:
	ld	a, (_allowX)
	bit	0, a
	jr	z, .LBB17_6
; %bb.5:
	ld	a, 63
	ld	hl, -8388608
	ld	(_playerVelX), hl
	ld	(_playerVelX+3), a
	.local	.LBB17_6
.LBB17_6:
	ld	l, (iy)
	ld	h, (iy + 1)
	ld	a, l
	bit	3, a
	jr	z, .LBB17_9
; %bb.7:
	ld	a, (_onFloor)
	bit	0, a
	jr	z, .LBB17_9
; %bb.8:
	ld	l, 0
	ld	de, (_jumpPower)
	ld	a, (_jumpPower+3)
	ld	(_playerVelY), de
	ld	(_playerVelY+3), a
	ld	a, l
	ld	(_onFloor), a
	.local	.LBB17_9
.LBB17_9:
	ret
	.local	.Lfunc_end17
.Lfunc_end17:
	.size	_playerControls, .Lfunc_end17-_playerControls
                                        ; -- End function
	.section	.text._tryMove,"ax",@progbits
	.globl	_tryMove                        ; -- Begin function tryMove
	.type	_tryMove,@function
_tryMove:                               ; @tryMove
; %bb.0:
	ld	hl, -18
	call	__frameset
	ld	a, 1
	ld	(_allowX), a
	ld	(_allowY), a
	ld	hl, (_playerVelX)
	ld	a, (_playerVelX+3)
	ld	e, a
	push	de
	push	hl
	call	_roundf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	ld	hl, (_player)
	add	hl, bc
	ld	(_player), hl
	call	_checkSolidCollision
	bit	0, a
	jp	z, .LBB18_5
; %bb.1:
	ld	iy, _cached_x_vel
	xor	a, a
	ld	(_allowX), a
	ld	hl, (_collision)
	ld	(ix - 12), hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	add	iy, de
	ld	hl, (iy)
	ld	e, (iy + 3)
	ld	bc, 0
	call	__fcmp
	jr	z, .LBB18_3
; %bb.2:
	ld	iy, _cached_x
	ld	hl, (_player)
	ld	(ix - 9), hl
	ld	bc, 3
	ld	hl, (ix - 12)
	call	__imulu
	ex	de, hl
	add	iy, de
	ld	de, (iy)
	ld	hl, (ix - 9)
	or	a, a
	sbc	hl, de
	push	hl
	pop	bc
	ld	(ix - 6), bc
	ld	a, (ix - 4)
	rlc	a
	sbc	a, a
	call	__ltof
	ld	hl, 2097152
	ld	e, 65
	call	__fdiv
	ld	(ix - 15), bc
	ld	l, a
	ld	(ix - 12), hl
	push	hl
	push	bc
	call	_roundf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	ld	hl, (ix - 9)
	call	__ftol
	add	hl, bc
	ld	bc, (ix - 12)
	ld	de, (ix - 15)
	jr	.LBB18_4
	.local	.LBB18_3
.LBB18_3:
	ld	hl, (_playerVelX)
	ld	a, (_playerVelX+3)
	ld	e, a
	push	de
	push	hl
	call	_roundf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__fneg
	call	__ftol
	ld	hl, (_player)
	add	hl, bc
	ld	de, 0
	xor	a, a
	ld	c, a
	.local	.LBB18_4
.LBB18_4:
	ld	(_player), hl
	ld	(_playerVelX), de
	ld	a, c
	ld	(_playerVelX+3), a
	.local	.LBB18_5
.LBB18_5:
	ld	hl, (_playerVelY)
	ld	a, (_playerVelY+3)
	ld	e, a
	push	de
	push	hl
	call	_roundf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__fneg
	call	__ftol
	ld	hl, (_player+3)
	add	hl, bc
	ld	(_player+3), hl
	call	_checkSolidCollision
	bit	0, a
	jp	z, .LBB18_10
; %bb.6:
	ld	iy, _cached_y_vel
	ld	d, 0
	ld	a, d
	ld	(_allowY), a
	ld	hl, (_playerVelY)
	ld	a, (_playerVelY+3)
	ld	e, a
	ld	(ix - 12), hl
	ld	(ix - 15), de
                                        ; kill: def $e killed $e killed $ude
	ld	bc, 0
	xor	a, a
	call	__fcmp
	jp	p, .LBB18_8
; %bb.7:
	ld	a, 1
	ld	(_onFloor), a
	.local	.LBB18_8
.LBB18_8:
	ld	hl, (_collision)
	ld	(ix - 18), hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	add	iy, de
	ld	hl, (iy)
	ld	de, (_player+3)
	ld	(ix - 9), de
	ld	e, (iy + 3)
	ld	bc, 0
	xor	a, a
	call	__fcmp
	jp	z, .LBB18_12
; %bb.9:
	ld	iy, _cached_y
	ld	bc, 3
	ld	hl, (ix - 18)
	call	__imulu
	ex	de, hl
	add	iy, de
	ld	hl, (iy)
	ld	de, (ix - 9)
	or	a, a
	sbc	hl, de
	push	hl
	pop	bc
	ld	(ix - 3), bc
	ld	a, (ix - 1)
	rlc	a
	sbc	a, a
	call	__ltof
	ld	hl, 2097152
	ld	e, 65
	call	__fdiv
	ld	(ix - 15), bc
	ld	l, a
	ld	(ix - 12), hl
	push	hl
	push	bc
	call	_roundf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__fneg
	call	__ftol
	ld	hl, (ix - 9)
	add	hl, bc
	ld	(_player+3), hl
	ld	hl, (ix - 15)
	ld	(_playerVelY), hl
	ld	hl, (ix - 12)
	ld	a, l
	jr	.LBB18_13
	.local	.LBB18_10
.LBB18_10:
	ld	bc, (_playerVelY)
	ld	a, (_playerVelY+3)
	or	a, a
	sbc	hl, hl
	ld	e, h
	call	__fcmp
	jp	p, .LBB18_14
; %bb.11:
	ld	a, e
	ld	(_onFloor), a
	jr	.LBB18_14
	.local	.LBB18_12
.LBB18_12:
	ld	hl, (ix - 15)
	push	hl
	ld	hl, (ix - 12)
	push	hl
	call	_roundf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	call	__ftol
	ld	hl, (ix - 9)
	add	hl, bc
	ld	(_player+3), hl
	or	a, a
	sbc	hl, hl
	ld	(_playerVelY), hl
	xor	a, a
	.local	.LBB18_13
.LBB18_13:
	ld	(_playerVelY+3), a
	.local	.LBB18_14
.LBB18_14:
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end18
.Lfunc_end18:
	.size	_tryMove, .Lfunc_end18-_tryMove
                                        ; -- End function
	.section	.text._MainMenu,"ax",@progbits
	.globl	_MainMenu                       ; -- Begin function MainMenu
	.type	_MainMenu,@function
_MainMenu:                              ; @MainMenu
; %bb.0:
	call	_kb_Scan
	ld	iy, -720866
	ld	l, (iy)
	ld	h, (iy + 1)
	ld	a, l
	bit	3, a
	jr	nz, .LBB19_5
; %bb.1:
	ld	l, (iy)
	ld	h, (iy + 1)
	ld.sis	bc, 1
	call	__sand
	bit	0, l
	ld	a, b
	jr	z, .LBB19_10
; %bb.2:
	ld	iyl, c
	ld	iyh, b
	ld	de, (_selected)
	ld	a, (_keyHold)
	push	de
	pop	hl
	ld	bc, 4
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	jp	p, .LBB19_9
; %bb.3:
	bit	0, a
	jr	nz, .LBB19_9
; %bb.4:
	inc	de
	jr	.LBB19_8
	.local	.LBB19_5
.LBB19_5:
	ld.sis	iy, 1
	ld	de, (_selected)
	ld	a, (_keyHold)
	push	de
	pop	hl
	ld	bc, 1
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	jp	m, .LBB19_9
; %bb.6:
	bit	0, a
	jr	nz, .LBB19_9
; %bb.7:
	dec	de
	.local	.LBB19_8
.LBB19_8:
	ld	(_selected), de
	.local	.LBB19_9
.LBB19_9:
	ld	a, 1
	ld	c, iyl
	ld	b, iyh
	.local	.LBB19_10
.LBB19_10:
	ld	(_keyHold), a
	ld	hl, -720868
	push	de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, e
	ld	h, d
	pop	de
	call	__sand
	bit	0, l
	jr	z, .LBB19_18
; %bb.11:
	ld	de, (_selected)
	push	de
	pop	hl
	ld	bc, 4
	or	a, a
	sbc	hl, bc
	jr	nc, .LBB19_18
; %bb.12:
	ld	hl, JTI19_0
	add	hl, de
	add	hl, de
	add	hl, de
	ld	hl, (hl)
	jp	(hl)
	.local	.LBB19_13
.LBB19_13:
	ld	hl, 1
	ld	(_gameState), hl
	ld	hl, (_current_level_idx)
	push	hl
	call	_LoadLevel
	pop	hl
	jr	.LBB19_18
	.local	.LBB19_14
.LBB19_14:
	ld	hl, 3
	jr	.LBB19_17
	.local	.LBB19_15
.LBB19_15:
	xor	a, a
	ld	(_running), a
	jr	.LBB19_18
	.local	.LBB19_16
.LBB19_16:
	ld	hl, 2
	.local	.LBB19_17
.LBB19_17:
	ld	(_gameState), hl
	.local	.LBB19_18
.LBB19_18:
	ld	hl, 255
	push	hl
	call	_gfx_FillScreen
	pop	hl
	ld	a, (_cubeColor)
	ld	l, a
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	hl, 10
	push	hl
	push	hl
	ld	hl, 120
	push	hl
	ld	hl, 180
	push	hl
	call	_gfx_FillRectangle
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	hl, 240
	push	hl
	ld	hl, 50
	push	hl
	or	a, a
	sbc	hl, hl
	push	hl
	ld	hl, 270
	push	hl
	call	_gfx_FillRectangle
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 224
	push	hl
	call	_gfx_SetColor
	pop	hl
	ld	hl, 40
	push	hl
	ld	hl, 20
	push	hl
	ld	hl, 180
	push	hl
	ld	hl, 200
	push	hl
	call	_gfx_FillRectangle
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 5
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	ld	hl, 224
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 5
	push	hl
	push	hl
	ld	hl, _.str.6
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 2
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	ld	hl, 224
	push	hl
	ld	hl, 4
	push	hl
	ld	hl, 100
	push	hl
	ld	hl, 5
	push	hl
	ld	hl, _menuItems
	push	hl
	call	_DrawMenuItems
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	pop	hl
	jp	_gfx_SwapDraw
	.local	.Lfunc_end19
.Lfunc_end19:
	.size	_MainMenu, .Lfunc_end19-_MainMenu
	.section	.rodata._MainMenu,"a",@progbits
JTI19_0:
	d24	.LBB19_13
	d24	.LBB19_16
	d24	.LBB19_14
	d24	.LBB19_15
                                        ; -- End function
	.section	.text._LevelSelect,"ax",@progbits
	.globl	_LevelSelect                    ; -- Begin function LevelSelect
	.type	_LevelSelect,@function
_LevelSelect:                           ; @LevelSelect
; %bb.0:
	call	_kb_Scan
	ld	hl, -720878
	push	de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, e
	ld	h, d
	pop	de
	ld	a, l
	bit	5, a
	jr	nz, .LBB20_4
; %bb.1:
	ld	hl, -720866
	ld	iyl, 1
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	dec	hl
	ld	a, e
	bit	3, a
	ld	de, 1
	jr	nz, .LBB20_5
; %bb.2:
	ld.sis	bc, 1
	push	de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, e
	ld	h, d
	pop	de
	call	__sand
	bit	0, l
	jr	nz, .LBB20_8
; %bb.3:
	ld	iyl, 0
	jr	.LBB20_12
	.local	.LBB20_4
.LBB20_4:
	or	a, a
	sbc	hl, hl
	ld	(_gameState), hl
	ret
	.local	.LBB20_5
.LBB20_5:
	ld	bc, (_current_level_idx)
	ld	de, (_highest_level)
	ld	a, (_keyHold)
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB20_12
; %bb.6:
	bit	0, a
	jr	nz, .LBB20_12
; %bb.7:
	inc	bc
	jr	.LBB20_11
	.local	.LBB20_8
.LBB20_8:
	ld	bc, (_current_level_idx)
	ld	a, (_keyHold)
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	m, .LBB20_12
; %bb.9:
	bit	0, a
	jr	nz, .LBB20_12
; %bb.10:
	dec	bc
	.local	.LBB20_11
.LBB20_11:
	ld	(_current_level_idx), bc
	.local	.LBB20_12
.LBB20_12:
	ld	a, iyl
	ld	(_keyHold), a
	ld	hl, 255
	push	hl
	call	_gfx_FillScreen
	pop	hl
	ld	hl, 2
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	or	a, a
	sbc	hl, hl
	push	hl
	call	_gfx_SetTextFGColor
	pop	hl
	ld	hl, 3
	push	hl
	push	hl
	ld	hl, _.str.7
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	hl, 2
	push	hl
	push	hl
	call	_gfx_SetTextScale
	pop	hl
	pop	hl
	ld	hl, 50
	push	hl
	ld	hl, 5
	push	hl
	call	_gfx_SetTextXY
	pop	hl
	pop	hl
	ld	hl, (_current_level_idx)
	inc	hl
	ld	de, 1
	push	de
	push	hl
	call	_gfx_PrintUInt
	pop	hl
	pop	hl
	ld	hl, 70
	push	hl
	ld	hl, 5
	push	hl
	ld	hl, _.str.8
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	hl, (_highest_level)
	inc	hl
	ld	de, 1
	push	de
	push	hl
	call	_gfx_PrintUInt
	pop	hl
	pop	hl
	ld	hl, 90
	push	hl
	ld	hl, 5
	push	hl
	ld	hl, _.str
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	call	_gfx_SwapDraw
	ret
	.local	.Lfunc_end20
.Lfunc_end20:
	.size	_LevelSelect, .Lfunc_end20-_LevelSelect
                                        ; -- End function
	.section	.rodata._.str,"a",@progbits
	.balign	1
	.local	_.str
_.str:
	.asciz	"test_level"

	.section	.rodata._.str.1,"a",@progbits
	.balign	1
	.local	_.str.1
_.str.1:
	.zero	1

	.section	.rodata._level_0_objects,"a",@progbits
	.balign	2
	.local	_level_0_objects
_level_0_objects:
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x41e80000                      ; float 29
	d32	0x42a60000                      ; float 83
	d24	50                              ; 0x32
	d24	10                              ; 0xa
	d32	0x41e80000                      ; float 29
	d32	0x42a60000                      ; float 83
	d24	50                              ; 0x32
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42fa0000                      ; float 125
	d32	0x42a60000                      ; float 83
	d24	50                              ; 0x32
	d24	10                              ; 0xa
	d32	0x42fa0000                      ; float 125
	d32	0x42a60000                      ; float 83
	d24	50                              ; 0x32
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43740000                      ; float 244
	d32	0x42a60000                      ; float 83
	d24	50                              ; 0x32
	d24	10                              ; 0xa
	d32	0x43740000                      ; float 244
	d32	0x42a60000                      ; float 83
	d24	50                              ; 0x32
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x41e80000                      ; float 29
	d32	0x43070000                      ; float 135
	d24	240                             ; 0xf0
	d24	10                              ; 0xa
	d32	0x41e80000                      ; float 29
	d32	0x43070000                      ; float 135
	d24	240                             ; 0xf0
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x3f800000                      ; float 1
	d32	0x42dc0000                      ; float 110
	d24	20                              ; 0x14
	d24	10                              ; 0xa
	d32	0x3f800000                      ; float 1
	d32	0x42dc0000                      ; float 110
	d24	20                              ; 0x14
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43868000                      ; float 269
	d32	0x42e60000                      ; float 115
	d24	10                              ; 0xa
	d24	30                              ; 0x1e
	d32	0x43740000                      ; float 244
	d32	0x42e60000                      ; float 115
	d24	10                              ; 0xa
	d24	30                              ; 0x1e
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x430e0000                      ; float 142
	d32	0x42fa0000                      ; float 125
	d24	10                              ; 0xa
	d24	10                              ; 0xa
	d32	0x430e0000                      ; float 142
	d32	0x42fa0000                      ; float 125
	d24	10                              ; 0xa
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43918000                      ; float 291
	d32	0x43060000                      ; float 134
	d24	30                              ; 0x1e
	d24	10                              ; 0xa
	d32	0x43918000                      ; float 291
	d32	0x42ba0000                      ; float 93
	d24	30                              ; 0x1e
	d24	10                              ; 0xa

	.section	.data._running,"aw",@progbits
	.balign	1
	.globl	_running
_running:
	db	1                               ; 0x1

	.section	.bss._selected,"aw",@nobits
	.balign	1
	.globl	_selected
_selected:
	.zero	3

	.section	.bss._score,"aw",@nobits
	.balign	1
	.globl	_score
_score:
	.zero	3

	.section	.bss._deaths,"aw",@nobits
	.balign	1
	.globl	_deaths
_deaths:
	.zero	3

	.section	.data._cubeColor,"aw",@progbits
	.balign	1
	.globl	_cubeColor
_cubeColor:
	db	240                             ; 0xf0

	.section	.data._colors,"aw",@progbits
	.balign	1
	.globl	_colors
_colors:
	.ascii	"\360\020\003\343P\340"

	.section	.bss._move_x,"aw",@nobits
	.balign	1
	.globl	_move_x
_move_x:
	.zero	3

	.section	.bss._move_y,"aw",@nobits
	.balign	1
	.globl	_move_y
_move_y:
	.zero	3

	.section	.data._speed,"aw",@progbits
	.balign	1
	.globl	_speed
_speed:
	d32	0x3dcccccd                      ; float 0.100000001

	.section	.data._jumpPower,"aw",@progbits
	.balign	1
	.globl	_jumpPower
_jumpPower:
	d32	0x40200000                      ; float 2.5

	.section	.data._allowX,"aw",@progbits
	.balign	1
	.globl	_allowX
_allowX:
	db	1                               ; 0x1

	.section	.data._allowY,"aw",@progbits
	.balign	1
	.globl	_allowY
_allowY:
	db	1                               ; 0x1

	.section	.bss._playerVelX,"aw",@nobits
	.balign	1
	.globl	_playerVelX
_playerVelX:
	.zero	4

	.section	.bss._playerVelY,"aw",@nobits
	.balign	1
	.globl	_playerVelY
_playerVelY:
	.zero	4

	.section	.bss._current_level_idx,"aw",@nobits
	.balign	1
	.globl	_current_level_idx
_current_level_idx:
	.zero	3

	.section	.bss._active_level,"aw",@nobits
	.balign	1
	.globl	_active_level
_active_level:
	.zero	3

	.section	.bss._active_object_count,"aw",@nobits
	.balign	2
	.globl	_active_object_count
_active_object_count:
	.zero	2

	.section	.bss._highest_level,"aw",@nobits
	.balign	1
	.globl	_highest_level
_highest_level:
	.zero	3

	.section	.rodata._.str.2,"a",@progbits
	.balign	1
	.local	_.str.2
_.str.2:
	.asciz	"FAULTSV"

	.section	.rodata._.str.1.3,"a",@progbits
	.balign	1
	.local	_.str.1.3
_.str.1.3:
	.asciz	"w"

	.section	.rodata._.str.2.4,"a",@progbits
	.balign	1
	.local	_.str.2.4
_.str.2.4:
	.asciz	"r"

	.section	.rodata._total_levels,"a",@progbits
	.balign	2
	.globl	_total_levels
_total_levels:
	dw	1                               ; 0x1

	.section	.data._max_dist,"aw",@progbits
	.balign	1
	.globl	_max_dist
_max_dist:
	d24	300                             ; 0x12c

	.section	.rodata._game_levels,"a",@progbits
	.balign	2
	.globl	_game_levels
_game_levels:
	d24	_.str
	d32	0x42480000                      ; float 50
	d32	0x42480000                      ; float 50
	d24	_.str.1
	dw	8                               ; 0x8
	d24	_level_0_objects
	.zero	1

	.section	.bss._player,"aw",@nobits
	.balign	1
	.globl	_player
_player:
	.zero	12

	.section	.bss._caption,"aw",@nobits
	.balign	1
	.globl	_caption
_caption:
	.zero	3

	.section	.bss._active_objects,"aw",@nobits
	.balign	2
	.globl	_active_objects
_active_objects:
	.zero	1080

	.section	.bss._object_active,"aw",@nobits
	.balign	1
	.globl	_object_active
_object_active:
	.zero	30

	.section	.bss._cached_x,"aw",@nobits
	.balign	1
	.globl	_cached_x
_cached_x:
	.zero	90

	.section	.bss._cached_y,"aw",@nobits
	.balign	1
	.globl	_cached_y
_cached_y:
	.zero	90

	.section	.bss._cached_w,"aw",@nobits
	.balign	1
	.globl	_cached_w
_cached_w:
	.zero	90

	.section	.bss._cached_h,"aw",@nobits
	.balign	1
	.globl	_cached_h
_cached_h:
	.zero	90

	.section	.bss._collision,"aw",@nobits
	.balign	1
	.globl	_collision
_collision:
	.zero	3

	.section	.bss._gameTimer,"aw",@nobits
	.balign	1
	.globl	_gameTimer
_gameTimer:
	.zero	3

	.section	.bss._cached_x_vel,"aw",@nobits
	.balign	1
	.globl	_cached_x_vel
_cached_x_vel:
	.zero	120

	.section	.bss._cached_y_vel,"aw",@nobits
	.balign	1
	.globl	_cached_y_vel
_cached_y_vel:
	.zero	120

	.section	.bss._cycle,"aw",@nobits
	.balign	1
	.globl	_cycle
_cycle:
	.zero	90

	.section	.bss._onFloor,"aw",@nobits
	.balign	1
	.globl	_onFloor
_onFloor:
	.zero	1

	.section	.bss._white,"aw",@nobits
	.balign	1
	.globl	_white
_white:
	.zero	1

	.section	.rodata._.str.3,"a",@progbits
	.balign	1
	.local	_.str.3
_.str.3:
	.asciz	"X Vel: %.2f"

	.section	.rodata._.str.4,"a",@progbits
	.balign	1
	.local	_.str.4
_.str.4:
	.asciz	"Y Vel: %.2f"

	.section	.rodata._.str.5,"a",@progbits
	.balign	1
	.local	_.str.5
_.str.5:
	.asciz	"On Floor: "

	.section	.bss._keyHold,"aw",@nobits
	.balign	1
	.globl	_keyHold
_keyHold:
	.zero	1

	.section	.bss._gameState,"aw",@nobits
	.balign	1
	.globl	_gameState
_gameState:
	.zero	3

	.section	.rodata._.str.6,"a",@progbits
	.balign	1
	.local	_.str.6
_.str.6:
	.asciz	"FAULT"

	.section	.bss._menuItems,"aw",@nobits
	.balign	1
	.globl	_menuItems
_menuItems:
	.zero	12

	.section	.rodata._.str.7,"a",@progbits
	.balign	1
	.local	_.str.7
_.str.7:
	.asciz	"Level Select"

	.section	.rodata._.str.8,"a",@progbits
	.balign	1
	.local	_.str.8
_.str.8:
	.asciz	"Highest level: "

	.section	.bss._play,"aw",@nobits
	.balign	1
	.globl	_play
_play:
	.zero	7

	.section	.bss._levels,"aw",@nobits
	.balign	1
	.globl	_levels
_levels:
	.zero	7

	.section	.bss._options,"aw",@nobits
	.balign	1
	.globl	_options
_options:
	.zero	7

	.section	.bss._quit,"aw",@nobits
	.balign	1
	.globl	_quit
_quit:
	.zero	7

	.section	.bss._colorIdx,"aw",@nobits
	.balign	1
	.globl	_colorIdx
_colorIdx:
	.zero	3

	.section	.bss._newPosition,"aw",@nobits
	.balign	1
	.globl	_newPosition
_newPosition:
	.zero	6

	.ident	"clang version 19.1.0 (https://github.com/CE-Programming/llvm-project ef28e9c54cd1333a6091ab2ffbd315b465fc5090)"
	.ident	"clang version 19.1.0 (https://github.com/CE-Programming/llvm-project ef28e9c54cd1333a6091ab2ffbd315b465fc5090)"
	.section	".note.GNU-stack","",@progbits
	.extern	_llvm.eh.sjlj.functioncontext
	.extern	__irems
	.extern	_gfx_FillRectangle
	.extern	_llvm.smax.i24
	.extern	_llvm.lifetime.end.p0
	.extern	__fadd
	.extern	__fcmp
	.extern	_gfx_SetTextBGColor
	.extern	__ltof
	.extern	_gfx_SwapDraw
	.extern	_ti_SetArchiveStatus
	.extern	_llvm.eh.sjlj.lsda
	.extern	__Unwind_SjLj_Unregister
	.extern	_gfx_FillScreen
	.extern	_gfx_SetDefaultPalette
	.extern	__idivs
	.extern	__frameset
	.extern	_kb_Scan
	.extern	__ftol
	.extern	__imulu
	.extern	__setflag
	.extern	__fdiv
	.extern	__fsub
	.extern	_gfx_PrintStringXY
	.extern	_roundf
	.extern	__fmul
	.extern	_llvm.memcpy.p0.p0.i24
	.extern	_gfx_SetColor
	.extern	_llvm.eh.sjlj.callsite
	.extern	_gfx_End
	.extern	_ti_Write
	.extern	_ti_Read
	.extern	_ti_Close
	.extern	_llvm.stacksave.p0
	.extern	__ultof
	.extern	_llvm.eh.sjlj.setup.dispatch
	.extern	_llvm.lifetime.start.p0
	.extern	_llvm.round.f32
	.extern	__frameset0
	.extern	_gfx_PrintUInt
	.extern	_llvm.frameaddress.p0
	.extern	_gfx_Rectangle
	.extern	__Unwind_SjLj_Register
	.extern	__sand
	.extern	_gfx_SetTextXY
	.extern	_llvm.stackrestore.p0
	.extern	_ti_Open
	.extern	_gfx_SetDraw
	.extern	_sprintf
	.extern	_gfx_SetTextFGColor
	.extern	__fneg
	.extern	_gfx_SetTextScale
	.extern	_gfx_Begin
