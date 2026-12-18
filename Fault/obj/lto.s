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
	ld	hl, _.str
	ld	de, _.str.1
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
	ld	hl, _.str
	ld	de, _.str.2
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
	ld	bc, 6
	push	de
	pop	hl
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
	ld	hl, -9
	call	__frameset
	ld	de, (ix + 6)
	ld	bc, 6
	push	de
	pop	hl
	or	a, a
	sbc	hl, bc
	jp	nc, .LBB2_4
; %bb.1:
	ld	iy, _game_levels
	ld	(_current_level_idx), de
	ld	bc, 20
	ex	de, hl
	call	__imulu
	ex	de, hl
	add	iy, de
	ld	(_active_level), iy
	ld	bc, (iy + 3)
	ld	a, (iy + 6)
	call	__ftol
	ld	(_player), bc
	ld	bc, (iy + 7)
	ld	a, (iy + 10)
	call	__ftol
	ld	(_player+3), bc
	ld	hl, (iy + 11)
	ld	(_caption), hl
	ld	(ix - 3), iy
	ld	de, (iy + 14)
	ld	hl, _active_object_count
	ld	(hl), e
	inc	hl
	ld	(hl), d
	or	a, a
	sbc	hl, hl
	ld	l, e
	ld	h, d
	ld	de, 0
	ld	bc, 36
	call	__imulu
	push	hl
	pop	bc
	.local	.LBB2_2
.LBB2_2:                                ; =>This Inner Loop Header: Depth=1
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	jr	z, .LBB2_4
; %bb.3:                                ;   in Loop: Header=BB2_2 Depth=1
	ld	hl, _active_objects
	add	hl, de
	ld	(ix - 9), hl
	ld	iy, (ix - 3)
	ld	hl, (iy + 16)
	add	hl, de
	ld	(ix - 6), de
	ld	de, (ix - 9)
	push	bc
	pop	iy
	ld	bc, 36
	ldir
	lea	bc, iy + 0
	ld	hl, (ix - 6)
	ld	de, 36
	add	hl, de
	ex	de, hl
	jr	.LBB2_2
	.local	.LBB2_4
.LBB2_4:                                ; %.loopexit
	ld	sp, ix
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
	ld	bc, 0
	ld	hl, (hl)
	ld	de, 0
	ld	e, l
	ld	d, h
	.local	.LBB12_1
.LBB12_1:                               ; =>This Inner Loop Header: Depth=1
	push	de
	pop	hl
	or	a, a
	sbc	hl, bc
	jp	z, .LBB12_6
; %bb.2:                                ;   in Loop: Header=BB12_1 Depth=1
	ld	(ix - 30), de
	ld	hl, _object_active
	add	hl, bc
	bit	0, (hl)
	jr	z, .LBB12_5
; %bb.3:                                ;   in Loop: Header=BB12_1 Depth=1
	ld	hl, (ix - 15)
	ld	a, (hl)
	or	a, a
	jr	nz, .LBB12_5
; %bb.4:                                ;   in Loop: Header=BB12_1 Depth=1
	ld	hl, (ix - 27)
	ld	hl, (hl)
	ld	(ix - 36), hl
	ld	(ix - 33), bc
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
	ld	bc, (ix - 33)
	pop	hl
	pop	hl
	bit	0, a
	jp	nz, .LBB12_8
	.local	.LBB12_5
.LBB12_5:                               ;   in Loop: Header=BB12_1 Depth=1
	inc	bc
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
	ld	de, (ix - 30)
	jp	.LBB12_1
	.local	.LBB12_6
.LBB12_6:
	push	de
	pop	bc
	.local	.LBB12_7
.LBB12_7:
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
                                        ; kill: def $a killed $a
	sbc	a, a
	ld	sp, ix
	pop	ix
	ret
	.local	.LBB12_8
.LBB12_8:
	ld	de, (ix - 30)
	jp	.LBB12_7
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
	jp	z, .LBB13_18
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
	ld	de, 0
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
	jp	z, .LBB13_12
; %bb.6:                                ;   in Loop: Header=BB13_1 Depth=1
	cp	a, 3
	jp	z, .LBB13_13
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
	ld	(_score), de
	ld	iy, (_active_level)
	lea	hl, iy + 0
	add	hl, bc
	or	a, a
	sbc	hl, bc
	ld	hl, 50
	push	hl
	pop	bc
	jr	z, .LBB13_11
; %bb.10:
	ld	bc, (iy + 3)
	ld	a, (iy + 6)
	call	__ftol
	push	bc
	pop	hl
	ld	bc, (iy + 7)
	ld	a, (iy + 10)
	call	__ftol
	.local	.LBB13_11
.LBB13_11:
	ld	(_player), hl
	ld	(_player+3), bc
	ld	(_gameTimer), de
	ld	hl, (_deaths)
	inc	hl
	ld	(_deaths), hl
	jr	.LBB13_18
	.local	.LBB13_12
.LBB13_12:
	ld.sis	hl, 0
	ld	iy, (ix - 24)
	ld	(iy), l
	ld	(iy + 1), h
	ld	hl, (_score)
	inc	hl
	ld	(_score), hl
	jr	.LBB13_18
	.local	.LBB13_13
.LBB13_13:
	ld	de, (_current_level_idx)
	ld	bc, 5
	push	de
	pop	hl
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	jp	p, .LBB13_15
; %bb.14:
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
	jp	p, .LBB13_16
	jr	.LBB13_17
	.local	.LBB13_15
.LBB13_15:
	push	de
	pop	bc
	.local	.LBB13_16
.LBB13_16:
	ld	(_highest_level), bc
	.local	.LBB13_17
.LBB13_17:
	or	a, a
	sbc	hl, hl
	ld	(_gameTimer), hl
	push	bc
	call	_LoadLevel
	pop	hl
	.local	.LBB13_18
.LBB13_18:                              ; %.loopexit
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end13
.Lfunc_end13:
	.size	_checkObjectCollisions, .Lfunc_end13-_checkObjectCollisions
                                        ; -- End function
	.section	.text._UpdateObjects,"ax",@progbits
	.globl	_UpdateObjects                  ; -- Begin function UpdateObjects
	.type	_UpdateObjects,@function
_UpdateObjects:                         ; @UpdateObjects
; %bb.0:
	ld	hl, -51
	call	__frameset
	ld	hl, _active_object_count
	ld	bc, 36
	ld	iy, 0
	ld	de, _cached_y
	ld	(ix - 9), de
	ld	de, _cached_x
	ld	(ix - 12), de
	ld	de, _object_active
	ld	(ix - 6), de
	ld	de, _cached_w
	ld	(ix - 15), de
	ld	de, _cached_h
	ld	(ix - 18), de
	ld	de, (hl)
	or	a, a
	sbc	hl, hl
	ld	l, e
	ld	h, d
	ld	de, (_gameTimer)
	ld	(ix - 21), de
	call	__imulu
	ex	de, hl
	lea	bc, iy + 0
	.local	.LBB14_1
.LBB14_1:                               ; =>This Inner Loop Header: Depth=1
	push	de
	pop	hl
	or	a, a
	sbc	hl, bc
	jp	z, .LBB14_14
; %bb.2:                                ;   in Loop: Header=BB14_1 Depth=1
	ld	(ix - 27), de
	ld	iy, _active_objects
	ld	(ix - 24), bc
	add	iy, bc
	ld	hl, (iy + 2)
	ld	bc, 0
	ld	c, l
	ld	b, h
	ld	hl, (ix - 21)
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	ld	a, 0
	ld	hl, (ix - 6)
	jp	m, .LBB14_13
; %bb.3:                                ;   in Loop: Header=BB14_1 Depth=1
	ld	(ix - 6), hl
	ld	hl, (iy + 4)
	ld	de, 0
	ld	e, l
	ld	d, h
	ld	(ix - 33), de
	ex	de, hl
	or	a, a
	sbc	hl, bc
	ld	(ix - 30), hl
	ld	de, 1
	or	a, a
	sbc	hl, de
	ld	hl, (ix - 6)
	call	pe, __setflag
	jp	m, .LBB14_13
; %bb.4:                                ;   in Loop: Header=BB14_1 Depth=1
	bit	0, (iy + 6)
	jr	z, .LBB14_10
; %bb.5:                                ;   in Loop: Header=BB14_1 Depth=1
	ld	iy, (ix - 30)
	add	iy, iy
	ld	hl, (ix - 21)
	or	a, a
	sbc	hl, bc
	lea	bc, iy + 0
	call	__irems
	push	hl
	pop	de
	ld	bc, 0
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	lea	hl, iy + 0
	jp	m, .LBB14_7
; %bb.6:                                ;   in Loop: Header=BB14_1 Depth=1
	or	a, a
	sbc	hl, hl
	.local	.LBB14_7
.LBB14_7:                               ;   in Loop: Header=BB14_1 Depth=1
	add	hl, de
	ex	de, hl
	lea	hl, iy + 0
	or	a, a
	sbc	hl, de
	push	hl
	pop	iy
	ld	hl, (ix - 30)
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	ld	bc, (ix - 24)
	jp	m, .LBB14_9
; %bb.8:                                ;   in Loop: Header=BB14_1 Depth=1
	push	de
	pop	iy
	.local	.LBB14_9
.LBB14_9:                               ;   in Loop: Header=BB14_1 Depth=1
	ld	(ix - 33), iy
	jr	.LBB14_12
	.local	.LBB14_10
.LBB14_10:                              ;   in Loop: Header=BB14_1 Depth=1
	ld	hl, (ix - 33)
	ld	de, (ix - 21)
	or	a, a
	sbc	hl, de
	ld	hl, (ix - 6)
	jp	c, .LBB14_13
; %bb.11:                               ;   in Loop: Header=BB14_1 Depth=1
	ld	hl, (ix - 21)
	or	a, a
	sbc	hl, bc
	ld	(ix - 33), hl
	ld	bc, (ix - 24)
	.local	.LBB14_12
.LBB14_12:                              ;   in Loop: Header=BB14_1 Depth=1
	ld	iy, _active_objects
	add	iy, bc
	ld	hl, (iy + 8)
	ld	(ix - 44), hl
	ld	e, (iy + 11)
	ld	(ix - 45), e
	ld	bc, (iy + 22)
	ld	a, (iy + 25)
	call	__fsub
	ld	(ix - 40), bc
	ld	e, a
	ld	bc, (ix - 33)
	ld	(ix - 3), bc
	ld	a, (ix - 1)
	rlc	a
	sbc	a, a
	call	__ltof
	push	bc
	pop	hl
	ld	(ix - 36), hl
	ld	d, a
	ld	(ix - 37), d
	ld	bc, (ix - 40)
	ld	a, e
	ld	e, d
	call	__fmul
	ld	(ix - 51), bc
	ld	e, a
	ld	bc, 0
	ld	a, c
	ld	bc, (ix - 30)
	call	__ultof
	push	bc
	pop	hl
	ld	(ix - 40), hl
	ld	d, a
	ld	(ix - 41), d
	ld	bc, (ix - 51)
	ld	a, e
	ld	e, d
	call	__fdiv
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (ix - 44)
	ld	a, (ix - 45)                    ; 1-byte Folded Reload
	call	__fadd
	call	__ftol
	ld	hl, (ix - 12)
	ld	(hl), bc
	ld	hl, (iy + 12)
	ld	(ix - 44), hl
	ld	d, (iy + 15)
	ld	bc, (iy + 26)
	ld	a, (iy + 29)
	ld	(ix - 48), iy
	ld	e, d
	call	__fsub
	ld	hl, (ix - 36)
	ld	e, (ix - 37)                    ; 1-byte Folded Reload
	call	__fmul
	ld	hl, (ix - 40)
	ld	e, (ix - 41)                    ; 1-byte Folded Reload
	call	__fdiv
	push	bc
	pop	hl
	ld	e, a
	ld	bc, (ix - 44)
	ld	a, d
	call	__fadd
	call	__ftol
	ld	hl, (ix - 9)
	ld	(hl), bc
	ld	de, (iy + 16)
	ld	hl, (iy + 30)
	or	a, a
	sbc	hl, de
	ld	bc, (ix - 33)
	call	__imulu
	ld	bc, (ix - 30)
	call	__idivs
	add	hl, de
	ld	iy, (ix - 15)
	ld	(iy), hl
	ld	iy, (ix - 48)
	ld	de, (iy + 19)
	ld	hl, (iy + 33)
	or	a, a
	sbc	hl, de
	ld	bc, (ix - 33)
	call	__imulu
	ld	bc, (ix - 30)
	call	__idivs
	add	hl, de
	ld	iy, (ix - 18)
	ld	(iy), hl
	ld	a, 1
	ld	hl, (ix - 6)
	.local	.LBB14_13
.LBB14_13:                              ;   in Loop: Header=BB14_1 Depth=1
	ld	(hl), a
	push	hl
	pop	bc
	ld	hl, (ix - 24)
	ld	de, 36
	add	hl, de
	ld	iy, (ix - 18)
	lea	iy, iy + 3
	ld	(ix - 18), iy
	ld	iy, (ix - 15)
	lea	iy, iy + 3
	ld	(ix - 15), iy
	inc	bc
	ld	(ix - 6), bc
	ld	iy, (ix - 12)
	lea	iy, iy + 3
	ld	(ix - 12), iy
	ld	iy, (ix - 9)
	lea	iy, iy + 3
	ld	(ix - 9), iy
	push	hl
	pop	bc
	ld	de, (ix - 27)
	jp	.LBB14_1
	.local	.LBB14_14
.LBB14_14:
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end14
.Lfunc_end14:
	.size	_UpdateObjects, .Lfunc_end14-_UpdateObjects
                                        ; -- End function
	.section	.text._main,"ax",@progbits
	.globl	_main                           ; -- Begin function main
	.type	_main,@function
_main:                                  ; @main
; %bb.0:
	ld	hl, -6
	call	__frameset
	ld	hl, 50
	ld	bc, 10
	ld	de, 100
	ld	(_player), hl
	ld	(_player+3), hl
	ld	(_player+6), bc
	ld	(_player+9), bc
	ld	(_gameFloor), hl
	ld	(_gameFloor+3), de
	ld	(_gameFloor+6), hl
	ld	(_gameFloor+9), bc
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
	ld	(ix - 3), hl
	ld	iy, _playerVelX
	lea	hl, iy + 3
	ld	(ix - 6), hl
	.local	.LBB15_1
.LBB15_1:                               ; =>This Inner Loop Header: Depth=1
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
	jp	nz, .LBB15_5
; %bb.2:                                ;   in Loop: Header=BB15_1 Depth=1
	call	_playerControls
	ld	hl, _player
	push	hl
	call	_tryMove
	pop	hl
	ld	bc, (_playerVelY)
	ld	hl, (ix - 3)
	ld	a, (hl)
	ld	hl, -3355443
	ld	e, 61
	call	__fadd
	ld	(_playerVelY), bc
	ld	(_playerVelY+3), a
	ld	bc, (_playerVelX)
	ld	hl, (ix - 6)
	ld	a, (hl)
	ld	hl, 6710886
	ld	e, 63
	call	__fmul
	ld	(_playerVelX), bc
	ld	(_playerVelX+3), a
	call	_UpdateObjects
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
	ld	a, (_onFloor)
	bit	0, a
	jr	z, .LBB15_4
; %bb.3:                                ;   in Loop: Header=BB15_1 Depth=1
	ld	a, (_white)
	ld	l, a
	push	hl
	ld	hl, _player
	push	hl
	call	_DrawOutlineRect
	pop	hl
	pop	hl
	.local	.LBB15_4
.LBB15_4:                               ;   in Loop: Header=BB15_1 Depth=1
	ld	hl, 222
	push	hl
	ld	hl, _gameFloor
	push	hl
	call	_DrawRect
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
	ld	hl, 10
	push	hl
	push	hl
	ld	hl, _.str.3
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	bc, (_playerVelX)
	ld	a, (_playerVelX+3)
	call	__ftoul
	ld	hl, 1
	push	hl
	push	bc
	call	_gfx_PrintUInt
	pop	hl
	pop	hl
	ld	hl, 20
	push	hl
	ld	hl, 10
	push	hl
	ld	hl, _.str.4
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	ld	bc, (_playerVelY)
	ld	a, (_playerVelY+3)
	call	__ftoul
	ld	hl, 1
	push	hl
	push	bc
	call	_gfx_PrintUInt
	pop	hl
	pop	hl
	call	_gfx_SwapDraw
	jp	.LBB15_1
	.local	.LBB15_5
.LBB15_5:
	call	_gfx_End
	or	a, a
	sbc	hl, hl
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end15
.Lfunc_end15:
	.size	_main, .Lfunc_end15-_main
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
	jr	z, .LBB16_2
; %bb.1:
	ld	a, -65
	ld	hl, -8388608
	ld	(_playerVelX), hl
	ld	(_playerVelX+3), a
	.local	.LBB16_2
.LBB16_2:
	ld	l, (iy)
	ld	h, (iy + 1)
	ld	a, l
	bit	2, a
	jr	z, .LBB16_4
; %bb.3:
	ld	a, 63
	ld	hl, -8388608
	ld	(_playerVelX), hl
	ld	(_playerVelX+3), a
	.local	.LBB16_4
.LBB16_4:
	ld	l, (iy)
	ld	h, (iy + 1)
	ld	a, l
	bit	3, a
	jr	z, .LBB16_7
; %bb.5:
	ld	a, (_onFloor)
	bit	0, a
	jr	z, .LBB16_7
; %bb.6:
	ld	de, 0
	ld	a, -64
	ld	l, d
	ld	(_playerVelY), de
	ld	(_playerVelY+3), a
	ld	a, l
	ld	(_onFloor), a
	.local	.LBB16_7
.LBB16_7:
	ret
	.local	.Lfunc_end16
.Lfunc_end16:
	.size	_playerControls, .Lfunc_end16-_playerControls
                                        ; -- End function
	.section	.text._tryMove,"ax",@progbits
	.globl	_tryMove                        ; -- Begin function tryMove
	.type	_tryMove,@function
_tryMove:                               ; @tryMove
; %bb.0:
	ld	hl, -13
	call	__frameset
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
	ld	(ix - 9), bc
	ld	(ix - 12), a                    ; 1-byte Folded Spill
	call	__ftol
	ld	iy, (ix + 6)
	ld	hl, (iy)
	add	hl, bc
	ld	(ix - 6), hl
	ld	(iy), hl
	ld	hl, (iy + 3)
	ld	(ix - 3), hl
	call	_checkSolidCollision
	bit	0, a
	jr	z, .LBB17_2
; %bb.1:
	ld	bc, (ix - 9)
	ld	a, (ix - 12)                    ; 1-byte Folded Reload
	call	__fneg
	call	__ftol
	ld	iy, (ix - 6)
	add	iy, bc
	ld	hl, (ix + 6)
	ld	(hl), iy
	or	a, a
	sbc	hl, hl
	ld	(_playerVelX), hl
	xor	a, a
	ld	(_playerVelX+3), a
	.local	.LBB17_2
.LBB17_2:
	ld	de, (_playerVelY)
	ld	a, (_playerVelY+3)
	ld	l, a
	ld	(ix - 6), hl
	push	hl
	ld	(ix - 9), de
	push	de
	call	_roundf
	push	hl
	pop	bc
	ld	a, e
	pop	hl
	pop	hl
	ld	(ix - 12), bc
	ld	(ix - 13), a                    ; 1-byte Folded Spill
	call	__ftol
	ld	hl, (ix - 3)
	add	hl, bc
	ld	iy, (ix + 6)
	ld	(ix - 3), hl
	ld	(iy + 3), hl
	call	_checkSolidCollision
	bit	0, a
	jr	z, .LBB17_6
; %bb.3:
	ld	bc, (ix - 12)
	ld	a, (ix - 13)                    ; 1-byte Folded Reload
	call	__fneg
	call	__ftol
	ld	hl, (ix - 3)
	add	hl, bc
	ld	iy, (ix + 6)
	ld	(iy + 3), hl
	or	a, a
	sbc	hl, hl
	ld	e, h
	ld	bc, (ix - 9)
	ld	iy, (ix - 6)
	ld	a, iyl
	call	__fcmp
	jp	p, .LBB17_5
; %bb.4:
	ld	a, 1
	ld	(_onFloor), a
	.local	.LBB17_5
.LBB17_5:
	or	a, a
	sbc	hl, hl
	ld	(_playerVelY), hl
	ld	a, e
	ld	(_playerVelY+3), a
	jp	.LBB17_8
	.local	.LBB17_6
.LBB17_6:
	ld	hl, (ix - 9)
	ld	de, (ix - 6)
                                        ; kill: def $e killed $e killed $ude
	ld	bc, 0
	xor	a, a
	call	__fcmp
	jp	p, .LBB17_8
; %bb.7:
	ld	(_onFloor), a
	.local	.LBB17_8
.LBB17_8:
	ld	sp, ix
	pop	ix
	ret
	.local	.Lfunc_end17
.Lfunc_end17:
	.size	_tryMove, .Lfunc_end17-_tryMove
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
	jr	nz, .LBB18_5
; %bb.1:
	ld	l, (iy)
	ld	h, (iy + 1)
	ld.sis	bc, 1
	call	__sand
	bit	0, l
	ld	a, b
	jr	z, .LBB18_10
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
	jp	p, .LBB18_9
; %bb.3:
	bit	0, a
	jr	nz, .LBB18_9
; %bb.4:
	inc	de
	jr	.LBB18_8
	.local	.LBB18_5
.LBB18_5:
	ld.sis	iy, 1
	ld	de, (_selected)
	ld	a, (_keyHold)
	push	de
	pop	hl
	ld	bc, 1
	or	a, a
	sbc	hl, bc
	call	pe, __setflag
	jp	m, .LBB18_9
; %bb.6:
	bit	0, a
	jr	nz, .LBB18_9
; %bb.7:
	dec	de
	.local	.LBB18_8
.LBB18_8:
	ld	(_selected), de
	.local	.LBB18_9
.LBB18_9:
	ld	a, 1
	ld	c, iyl
	ld	b, iyh
	.local	.LBB18_10
.LBB18_10:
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
	jr	z, .LBB18_18
; %bb.11:
	ld	de, (_selected)
	push	de
	pop	hl
	ld	bc, 4
	or	a, a
	sbc	hl, bc
	jr	nc, .LBB18_18
; %bb.12:
	ld	hl, JTI18_0
	add	hl, de
	add	hl, de
	add	hl, de
	ld	hl, (hl)
	jp	(hl)
	.local	.LBB18_13
.LBB18_13:
	ld	hl, 1
	ld	(_gameState), hl
	ld	hl, (_current_level_idx)
	push	hl
	call	_LoadLevel
	pop	hl
	jr	.LBB18_18
	.local	.LBB18_14
.LBB18_14:
	ld	hl, 3
	jr	.LBB18_17
	.local	.LBB18_15
.LBB18_15:
	xor	a, a
	ld	(_running), a
	jr	.LBB18_18
	.local	.LBB18_16
.LBB18_16:
	ld	hl, 2
	.local	.LBB18_17
.LBB18_17:
	ld	(_gameState), hl
	.local	.LBB18_18
.LBB18_18:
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
	ld	hl, _.str.5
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
	.local	.Lfunc_end18
.Lfunc_end18:
	.size	_MainMenu, .Lfunc_end18-_MainMenu
	.section	.rodata._MainMenu,"a",@progbits
JTI18_0:
	d24	.LBB18_13
	d24	.LBB18_16
	d24	.LBB18_14
	d24	.LBB18_15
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
	jr	nz, .LBB19_4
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
	jr	nz, .LBB19_5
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
	jr	nz, .LBB19_8
; %bb.3:
	ld	iyl, 0
	jr	.LBB19_12
	.local	.LBB19_4
.LBB19_4:
	or	a, a
	sbc	hl, hl
	ld	(_gameState), hl
	ret
	.local	.LBB19_5
.LBB19_5:
	ld	bc, (_current_level_idx)
	ld	de, (_highest_level)
	ld	a, (_keyHold)
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	p, .LBB19_12
; %bb.6:
	bit	0, a
	jr	nz, .LBB19_12
; %bb.7:
	inc	bc
	jr	.LBB19_11
	.local	.LBB19_8
.LBB19_8:
	ld	bc, (_current_level_idx)
	ld	a, (_keyHold)
	push	bc
	pop	hl
	or	a, a
	sbc	hl, de
	call	pe, __setflag
	jp	m, .LBB19_12
; %bb.9:
	bit	0, a
	jr	nz, .LBB19_12
; %bb.10:
	dec	bc
	.local	.LBB19_11
.LBB19_11:
	ld	(_current_level_idx), bc
	.local	.LBB19_12
.LBB19_12:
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
	ld	hl, _.str.6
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
	ld	hl, _.str.7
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
	ld	hl, (_current_level_idx)
	ld	bc, 20
	call	__imulu
	ex	de, hl
	ld	hl, _game_levels
	add	hl, de
	ld	hl, (hl)
	ld	de, 90
	push	de
	ld	de, 5
	push	de
	push	hl
	call	_gfx_PrintStringXY
	pop	hl
	pop	hl
	pop	hl
	call	_gfx_SwapDraw
	ret
	.local	.Lfunc_end19
.Lfunc_end19:
	.size	_LevelSelect, .Lfunc_end19-_LevelSelect
                                        ; -- End function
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

	.section	.rodata._.str,"a",@progbits
	.balign	1
	.local	_.str
_.str:
	.asciz	"FAULTSV"

	.section	.rodata._.str.1,"a",@progbits
	.balign	1
	.local	_.str.1
_.str.1:
	.asciz	"w"

	.section	.rodata._.str.2,"a",@progbits
	.balign	1
	.local	_.str.2
_.str.2:
	.asciz	"r"

	.section	.data._max_dist,"aw",@progbits
	.balign	1
	.globl	_max_dist
_max_dist:
	d24	300                             ; 0x12c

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

	.section	.bss._gameTimer,"aw",@nobits
	.balign	1
	.globl	_gameTimer
_gameTimer:
	.zero	3

	.section	.bss._onFloor,"aw",@nobits
	.balign	1
	.globl	_onFloor
_onFloor:
	.zero	1

	.section	.bss._gameFloor,"aw",@nobits
	.balign	1
	.globl	_gameFloor
_gameFloor:
	.zero	12

	.section	.bss._white,"aw",@nobits
	.balign	1
	.globl	_white
_white:
	.zero	1

	.section	.rodata._.str.3,"a",@progbits
	.balign	1
	.local	_.str.3
_.str.3:
	.asciz	"X Vel: "

	.section	.rodata._.str.4,"a",@progbits
	.balign	1
	.local	_.str.4
_.str.4:
	.asciz	"Y Vel: "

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

	.section	.rodata._.str.5,"a",@progbits
	.balign	1
	.local	_.str.5
_.str.5:
	.asciz	"FAULT"

	.section	.bss._menuItems,"aw",@nobits
	.balign	1
	.globl	_menuItems
_menuItems:
	.zero	12

	.section	.rodata._.str.6,"a",@progbits
	.balign	1
	.local	_.str.6
_.str.6:
	.asciz	"Level Select"

	.section	.rodata._.str.7,"a",@progbits
	.balign	1
	.local	_.str.7
_.str.7:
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

	.section	.rodata._total_levels,"a",@progbits
	.balign	2
	.globl	_total_levels
_total_levels:
	dw	6                               ; 0x6

	.section	.rodata._.str.8,"a",@progbits
	.balign	1
	.local	_.str.8
_.str.8:
	.asciz	"Getting Started"

	.section	.rodata._.str.1.9,"a",@progbits
	.balign	1
	.local	_.str.1.9
_.str.1.9:
	.asciz	"Arrow keys to move."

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
	d32	0x429a0000                      ; float 77
	d32	0x42bc0000                      ; float 94
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	d32	0x429a0000                      ; float 77
	d32	0x42bc0000                      ; float 94
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42d60000                      ; float 107
	d32	0x42800000                      ; float 64
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	d32	0x42d60000                      ; float 107
	d32	0x42800000                      ; float 64
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x41a00000                      ; float 20
	d32	0x42bc0000                      ; float 94
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	d32	0x41a00000                      ; float 20
	d32	0x42bc0000                      ; float 94
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	db	3                               ; 0x3
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	28                              ; 0x1c
	d32	0x43808000                      ; float 257
	d32	0x433b0000                      ; float 187
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	d32	0x43808000                      ; float 257
	d32	0x433b0000                      ; float 187
	d24	20                              ; 0x14
	d24	20                              ; 0x14

	.section	.rodata._.str.2.10,"a",@progbits
	.balign	1
	.local	_.str.2.10
_.str.2.10:
	.asciz	"Danger"

	.section	.rodata._.str.3.11,"a",@progbits
	.balign	1
	.local	_.str.3.11
_.str.3.11:
	.asciz	"Watch out for courrupted walls!"

	.section	.rodata._level_1_objects,"a",@progbits
	.balign	2
	.local	_level_1_objects
_level_1_objects:
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x429a0000                      ; float 77
	d32	0x42ba0000                      ; float 93
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	d32	0x429a0000                      ; float 77
	d32	0x42ba0000                      ; float 93
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42ea0000                      ; float 117
	d32	0x3f800000                      ; float 1
	d24	10                              ; 0xa
	d24	102                             ; 0x66
	d32	0x42ea0000                      ; float 117
	d32	0x3f800000                      ; float 1
	d24	10                              ; 0xa
	d24	102                             ; 0x66
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x3f800000                      ; float 1
	d32	0x42ba0000                      ; float 93
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	d32	0x3f800000                      ; float 1
	d32	0x42ba0000                      ; float 93
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	db	3                               ; 0x3
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	28                              ; 0x1c
	d32	0x43808000                      ; float 257
	d32	0x433b0000                      ; float 187
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	d32	0x43808000                      ; float 257
	d32	0x433b0000                      ; float 187
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x43080000                      ; float 136
	d32	0x430b0000                      ; float 139
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	d32	0x43080000                      ; float 136
	d32	0x430b0000                      ; float 139
	d24	10                              ; 0xa
	d24	40                              ; 0x28

	.section	.rodata._.str.4.12,"a",@progbits
	.balign	1
	.local	_.str.4.12
_.str.4.12:
	.asciz	"Weave"

	.section	.rodata._.str.5.13,"a",@progbits
	.balign	1
	.local	_.str.5.13
_.str.5.13:
	.zero	1

	.section	.rodata._level_2_objects,"a",@progbits
	.balign	2
	.local	_level_2_objects
_level_2_objects:
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42a00000                      ; float 80
	d32	0x00000000                      ; float 0
	d24	10                              ; 0xa
	d24	100                             ; 0x64
	d32	0x42a00000                      ; float 80
	d32	0x00000000                      ; float 0
	d24	10                              ; 0xa
	d24	100                             ; 0x64
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x3f800000                      ; float 1
	d32	0x43130000                      ; float 147
	d24	200                             ; 0xc8
	d24	10                              ; 0xa
	d32	0x3f800000                      ; float 1
	d32	0x43130000                      ; float 147
	d24	200                             ; 0xc8
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42b40000                      ; float 90
	d32	0x42b40000                      ; float 90
	d24	110                             ; 0x6e
	d24	10                              ; 0xa
	d32	0x42b40000                      ; float 90
	d32	0x42b40000                      ; float 90
	d24	110                             ; 0x6e
	d24	10                              ; 0xa
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x42d20000                      ; float 105
	d32	0x42f40000                      ; float 122
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	d32	0x42d20000                      ; float 105
	d32	0x42f40000                      ; float 122
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x431a0000                      ; float 154
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	d32	0x431a0000                      ; float 154
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43818000                      ; float 259
	d32	0x3f800000                      ; float 1
	d24	10                              ; 0xa
	d24	200                             ; 0xc8
	d32	0x43818000                      ; float 259
	d32	0x3f800000                      ; float 1
	d24	10                              ; 0xa
	d24	200                             ; 0xc8
	db	3                               ; 0x3
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	28                              ; 0x1c
	d32	0x41c00000                      ; float 24
	d32	0x43390000                      ; float 185
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	d32	0x41c00000                      ; float 24
	d32	0x43390000                      ; float 185
	d24	20                              ; 0x14
	d24	20                              ; 0x14

	.section	.rodata._.str.6.14,"a",@progbits
	.balign	1
	.local	_.str.6.14
_.str.6.14:
	.asciz	"Moving Walls"

	.section	.rodata._.str.7.15,"a",@progbits
	.balign	1
	.local	_.str.7.15
_.str.7.15:
	.asciz	"They can move too..."

	.section	.rodata._level_3_objects,"a",@progbits
	.balign	2
	.local	_level_3_objects
_level_3_objects:
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x3f800000                      ; float 1
	d32	0x43130000                      ; float 147
	d24	320                             ; 0x140
	d24	10                              ; 0xa
	d32	0x3f800000                      ; float 1
	d32	0x43130000                      ; float 147
	d24	320                             ; 0x140
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0xbf800000                      ; float -1
	d32	0x42b40000                      ; float 90
	d24	320                             ; 0x140
	d24	10                              ; 0xa
	d32	0xbf800000                      ; float -1
	d32	0x42b40000                      ; float 90
	d24	320                             ; 0x140
	d24	10                              ; 0xa
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x42d20000                      ; float 105
	d32	0x42f40000                      ; float 122
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	d32	0x42d20000                      ; float 105
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x43530000                      ; float 211
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	d32	0x43530000                      ; float 211
	d32	0x42f40000                      ; float 122
	d24	10                              ; 0xa
	d24	25                              ; 0x19
	db	3                               ; 0x3
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	28                              ; 0x1c
	d32	0x438f8000                      ; float 287
	d32	0x42e40000                      ; float 114
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	d32	0x438f8000                      ; float 287
	d32	0x42e40000                      ; float 114
	d24	20                              ; 0x14
	d24	20                              ; 0x14

	.section	.rodata._.str.8.16,"a",@progbits
	.balign	1
	.local	_.str.8.16
_.str.8.16:
	.asciz	"Tunnel Rush"

	.section	.rodata._level_4_objects,"a",@progbits
	.balign	2
	.local	_level_4_objects
_level_4_objects:
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x00000000                      ; float 0
	d32	0x43130000                      ; float 147
	d24	125                             ; 0x7d
	d24	10                              ; 0xa
	d32	0x00000000                      ; float 0
	d32	0x43130000                      ; float 147
	d24	125                             ; 0x7d
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x421c0000                      ; float 39
	d32	0x42b40000                      ; float 90
	d24	280                             ; 0x118
	d24	10                              ; 0xa
	d32	0x421c0000                      ; float 39
	d32	0x42b40000                      ; float 90
	d24	280                             ; 0x118
	d24	10                              ; 0xa
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	200                             ; 0xc8
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x43840000                      ; float 264
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	47                              ; 0x2f
	d32	0x00000000                      ; float 0
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	47                              ; 0x2f
	db	3                               ; 0x3
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	28                              ; 0x1c
	d32	0x438f8000                      ; float 287
	d32	0x42e40000                      ; float 114
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	d32	0x438f8000                      ; float 287
	d32	0x42e40000                      ; float 114
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x421c0000                      ; float 39
	d32	0x00000000                      ; float 0
	d24	10                              ; 0xa
	d24	100                             ; 0x64
	d32	0x421c0000                      ; float 39
	d32	0x00000000                      ; float 0
	d24	10                              ; 0xa
	d24	100                             ; 0x64
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43290000                      ; float 169
	d32	0x43130000                      ; float 147
	d24	150                             ; 0x96
	d24	10                              ; 0xa
	d32	0x43290000                      ; float 169
	d32	0x43130000                      ; float 147
	d24	150                             ; 0x96
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42e60000                      ; float 115
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	30                              ; 0x1e
	d32	0x42e60000                      ; float 115
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	30                              ; 0x1e
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42e60000                      ; float 115
	d32	0x433b0000                      ; float 187
	d24	64                              ; 0x40
	d24	10                              ; 0xa
	d32	0x42e60000                      ; float 115
	d32	0x433b0000                      ; float 187
	d24	64                              ; 0x40
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43290000                      ; float 169
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	30                              ; 0x1e
	d32	0x43290000                      ; float 169
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	30                              ; 0x1e

	.section	.rodata._.str.9,"a",@progbits
	.balign	1
	.local	_.str.9
_.str.9:
	.asciz	"Maze"

	.section	.rodata._level_5_objects,"a",@progbits
	.balign	2
	.local	_level_5_objects
_level_5_objects:
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x3f800000                      ; float 1
	d32	0x43130000                      ; float 147
	d24	75                              ; 0x4b
	d24	10                              ; 0xa
	d32	0x3f800000                      ; float 1
	d32	0x43130000                      ; float 147
	d24	75                              ; 0x4b
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x421c0000                      ; float 39
	d32	0x42b40000                      ; float 90
	d24	235                             ; 0xeb
	d24	10                              ; 0xa
	d32	0x421c0000                      ; float 39
	d32	0x42b40000                      ; float 90
	d24	235                             ; 0xeb
	d24	10                              ; 0xa
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	150                             ; 0x96
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x439a8000                      ; float 309
	d32	0x3f800000                      ; float 1
	d24	10                              ; 0xa
	d24	39                              ; 0x27
	d32	0x42e60000                      ; float 115
	d32	0x3f800000                      ; float 1
	d24	10                              ; 0xa
	d24	39                              ; 0x27
	db	3                               ; 0x3
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	28                              ; 0x1c
	d32	0x438f8000                      ; float 287
	d32	0x42e40000                      ; float 114
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	d32	0x438f8000                      ; float 287
	d32	0x42e40000                      ; float 114
	d24	20                              ; 0x14
	d24	20                              ; 0x14
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x421c0000                      ; float 39
	d32	0x00000000                      ; float 0
	d24	10                              ; 0xa
	d24	50                              ; 0x32
	d32	0x421c0000                      ; float 39
	d32	0x00000000                      ; float 0
	d24	10                              ; 0xa
	d24	50                              ; 0x32
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42f80000                      ; float 124
	d32	0x43130000                      ; float 147
	d24	150                             ; 0x96
	d24	10                              ; 0xa
	d32	0x42f80000                      ; float 124
	d32	0x43130000                      ; float 147
	d24	150                             ; 0x96
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42e60000                      ; float 115
	d32	0x42200000                      ; float 40
	d24	10                              ; 0xa
	d24	60                              ; 0x3c
	d32	0x42e60000                      ; float 115
	d32	0x42200000                      ; float 40
	d24	10                              ; 0xa
	d24	60                              ; 0x3c
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x41f80000                      ; float 31
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	30                              ; 0x1e
	d32	0x41f80000                      ; float 31
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	30                              ; 0x1e
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43240000                      ; float 164
	d32	0x42200000                      ; float 40
	d24	155                             ; 0x9b
	d24	10                              ; 0xa
	d32	0x43240000                      ; float 164
	d32	0x42200000                      ; float 40
	d24	155                             ; 0x9b
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42f80000                      ; float 124
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	50                              ; 0x32
	d32	0x42f80000                      ; float 124
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	50                              ; 0x32
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43530000                      ; float 211
	d32	0x43480000                      ; float 200
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	d32	0x43530000                      ; float 211
	d32	0x43480000                      ; float 200
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42940000                      ; float 74
	d32	0x43480000                      ; float 200
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	d32	0x42940000                      ; float 74
	d32	0x43480000                      ; float 200
	d24	10                              ; 0xa
	d24	40                              ; 0x28
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43828000                      ; float 261
	d32	0x43480000                      ; float 200
	d24	60                              ; 0x3c
	d24	10                              ; 0xa
	d32	0x43828000                      ; float 261
	d32	0x43480000                      ; float 200
	d24	60                              ; 0x3c
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x43840000                      ; float 264
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	48                              ; 0x30
	d32	0x43840000                      ; float 264
	d32	0x42c80000                      ; float 100
	d24	10                              ; 0xa
	d24	48                              ; 0x30
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	200                             ; 0xc8
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x43890000                      ; float 274
	d32	0x42b40000                      ; float 90
	d24	45                              ; 0x2d
	d24	10                              ; 0xa
	d32	0x43890000                      ; float 274
	d32	0x42b40000                      ; float 90
	d24	5                               ; 0x5
	d24	10                              ; 0xa
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x435d0000                      ; float 221
	d32	0x43480000                      ; float 200
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	d32	0x43800000                      ; float 256
	d32	0x43480000                      ; float 200
	d24	5                               ; 0x5
	d24	10                              ; 0xa
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x43530000                      ; float 211
	d32	0x431d0000                      ; float 157
	d24	10                              ; 0xa
	d24	20                              ; 0x14
	d32	0x43530000                      ; float 211
	d32	0x43340000                      ; float 180
	d24	10                              ; 0xa
	d24	20                              ; 0x14
	db	1                               ; 0x1
	.zero	1
	dw	0                               ; 0x0
	dw	200                             ; 0xc8
	db	1                               ; 0x1
	db	224                             ; 0xe0
	d32	0x3f800000                      ; float 1
	d32	0x42f00000                      ; float 120
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	d32	0x43600000                      ; float 224
	d32	0x42f00000                      ; float 120
	d24	40                              ; 0x28
	d24	10                              ; 0xa
	db	0                               ; 0x0
	.zero	1
	dw	0                               ; 0x0
	dw	100                             ; 0x64
	db	1                               ; 0x1
	db	0                               ; 0x0
	d32	0x42f80000                      ; float 124
	d32	0x43020000                      ; float 130
	d24	10                              ; 0xa
	d24	18                              ; 0x12
	d32	0x42f80000                      ; float 124
	d32	0x43020000                      ; float 130
	d24	10                              ; 0xa
	d24	18                              ; 0x12

	.section	.rodata._game_levels,"a",@progbits
	.balign	2
	.globl	_game_levels
_game_levels:
	d24	_.str.8
	d32	0x42480000                      ; float 50
	d32	0x42480000                      ; float 50
	d24	_.str.1.9
	dw	4                               ; 0x4
	d24	_level_0_objects
	.zero	1
	d24	_.str.2.10
	d32	0x42480000                      ; float 50
	d32	0x42480000                      ; float 50
	d24	_.str.3.11
	dw	5                               ; 0x5
	d24	_level_1_objects
	.zero	1
	d24	_.str.4.12
	d32	0x42200000                      ; float 40
	d32	0x42480000                      ; float 50
	d24	_.str.5.13
	dw	7                               ; 0x7
	d24	_level_2_objects
	.zero	1
	d24	_.str.6.14
	d32	0x42200000                      ; float 40
	d32	0x42fa0000                      ; float 125
	d24	_.str.7.15
	dw	5                               ; 0x5
	d24	_level_3_objects
	.zero	1
	d24	_.str.8.16
	d32	0x41a00000                      ; float 20
	d32	0x41c80000                      ; float 25
	d24	_.str.5.13
	dw	9                               ; 0x9
	d24	_level_4_objects
	.zero	1
	d24	_.str.9
	d32	0x41a00000                      ; float 20
	d32	0x41c80000                      ; float 25
	d24	_.str.5.13
	dw	19                              ; 0x13
	d24	_level_5_objects
	.zero	1

	.ident	"clang version 19.1.0 (https://github.com/CE-Programming/llvm-project ef28e9c54cd1333a6091ab2ffbd315b465fc5090)"
	.ident	"clang version 19.1.0 (https://github.com/CE-Programming/llvm-project ef28e9c54cd1333a6091ab2ffbd315b465fc5090)"
	.section	".note.GNU-stack","",@progbits
	.extern	_llvm.eh.sjlj.functioncontext
	.extern	_llvm.smax.i24
	.extern	__irems
	.extern	_gfx_FillRectangle
	.extern	__ftoul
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
	.extern	_llvm.stacksave.p0
	.extern	_ti_Close
	.extern	__ultof
	.extern	_llvm.eh.sjlj.setup.dispatch
	.extern	_llvm.round.f32
	.extern	_llvm.lifetime.start.p0
	.extern	__frameset0
	.extern	_gfx_PrintUInt
	.extern	_llvm.frameaddress.p0
	.extern	__Unwind_SjLj_Register
	.extern	_gfx_Rectangle
	.extern	__sand
	.extern	_gfx_SetTextXY
	.extern	_llvm.stackrestore.p0
	.extern	_ti_Open
	.extern	_gfx_SetDraw
	.extern	_gfx_SetTextFGColor
	.extern	__fneg
	.extern	_gfx_SetTextScale
	.extern	_gfx_Begin
