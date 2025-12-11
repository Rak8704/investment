function showQrCode(id){
    document.getElementById(id).classList.add('show')
    scroller(document.getElementById(id))
}

function hideQrCode(id){
    document.getElementById(id).classList.remove('show')
    scroller(document.getElementById(id))
}

function scroller(panel){
    if (panel.style.maxHeight) {
        panel.style.maxHeight = null;
      } else {
        panel.style.maxHeight = panel.scrollHeight + "px";
      }
}

function toggleQR(id, button){
    if(document.getElementById(id).classList.contains('show')){
        hideQrCode(id);
        button.innerHTML = 'Click to Show QR code'
    }
    else{
        showQrCode(id);
        button.innerHTML = 'Click to Hide QR code'
    }
}