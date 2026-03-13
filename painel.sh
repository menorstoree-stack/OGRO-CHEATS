#!/data/data/com.termux/files/usr/bin/bash
clear
echo "OGRO CHEATS - ACESSO"
read -p "LOGIN: " L
read -p "SENHA: " S
if [ "$L" = "sup" ] && [ "$S" = "sup" ]; then
    echo "ACESSO PERMITIDO!"
    while true; do
        clear
        echo "[1] OTIMIZAR [2] PASS REPLAY [3] ABRIR FF [4] SAIR"
        read -p "ESCOLHA: " OPC
        case $OPC in
            1) echo "OTIMIZANDO..."; sleep 2 ;;
            2)
                SRC="/sdcard/Android/data/com.dts.freefiremax/files/MReplays"
                DST="/sdcard/Android/data/com.dts.freefireth/files/MReplays"
                mkdir -p $DST
                cp -f $SRC/*.bin $DST/ 2>/dev/null
                cp -f $SRC/*.json $DST/ 2>/dev/null
                sed -i 's/"[Vv]ersion":"[^"]*"/"Version":"1.120.1"/' $DST/*.json 2>/dev/null
                echo "REPLAY PRONTO"; sleep 2 ;;
            3) am start -n com.dts.freefiremax/com.dts.freefiremax.GameMain ;;
            4) echo "ATÉ LOGO!"; exit 0 ;;
            *) echo "OPÇÃO ERRADA"; sleep 1 ;;
        esac
    done
else
    echo "DADOS ERRADOS"; sleep 2; bash $0
fi
