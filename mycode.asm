
org 100h 
;standart bir baþlangýç adresi

jmp start
;Ana programa atla ve baþla       
; Mesajlar
msg1 db 'KEDI MAMA KABI', 0Dh, 0Ah, '$'
;1.mesaj çýktýsý
msg2 db 'BESLENIYOR...', 0Dh, 0Ah, '$' 
;2.mesaj çýktýsý
msg3 db 'BEKLENIYOR...', 0Dh, 0Ah, '$'    
;3.mesaj çýktýsý
sayac db 0 
;layýn kaç kez gerçekleþtiðini saymak için kullanýlýr     
son_zaman dw 0
;önceki zaman deðerini saklamak için kullanýlýr.  

start:
    ; Ekraný temizle
    mov ax, 3 ;AH registerýna 3 deðerini yükler.
    int 10h ;AH'daki fonksiyona göre ekraný ayarlar
    
    mov dx, offset msg1  ;deðiþkeninin bellek adresini DX registerýna yükler.
    ;DX'teki adresten baþlayarak '$' karakterine kadar olan metni yazdýrýr.
    mov ah, 9 ;AH registerýna 9 deðerini yükler.
    int 21h
    
    mov ah, 0
    int 1Ah     ; CX:DX = saat sayacý
    mov son_zaman, dx

dongu:
    
    mov ah, 0  ;AH registerýna 0 deðerini yükler
    int 1Ah ;BIOS zaman servis kesmesini çaðýrýr.
    ;aat tiklerini (yaklaþýk 18.2 tik/saniye) CX:DX register çiftine yükler.    
    
    ; Zaman farkýný kontrol et
    sub dx, son_zaman
    cmp dx, 18   ; Yaklaþýk 1 saniye (18.2 tick/saniye)
    jb bekle ;(jump if below)
    
    mov ah, 0
    int 1Ah ;Mevcut saat sayacý deðerini CX:DX'e yükler.
    mov son_zaman, dx ;DX'teki yeni zaman deðerini son_zaman deðiþkenine kaydeder
    
    inc sayac  ;sayac deðiþkeninin deðerini 1 artýrýr.
    
    cmp sayac, 10  ;sayac deðiþkeninin deðerini 10 ile karþýlaþtýrýr.
    jl bekle   ;(jump if less)
    
    mov dx, offset msg2 ;"BESLENIYOR..." mesajýný yazdýrýr.
    mov ah, 9
    int 21h
    
    
    mov sayac, 0
    mov dx, offset msg3 ;"BEKLENIYOR..." mesajýný yazdýrýr.
    mov ah, 9
    int 21h

bekle:
    
    mov cx, 100h
bekle_dongu: ;Bu etiketi bir döngünün baþlangýcýný iþaretler.
    loop bekle_dongu  ;CX registerýnýn deðerini 1 azaltýr
    
    jmp dongu ;programýn tekrar ana döngünün baþýna dönmesini saðlar  

ret   ;programýn sonunu iþaret eder                    
