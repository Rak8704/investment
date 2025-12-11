

function openModal(id){
    document.getElementById(id).classList.add('open')
}

function closeModal(id){
    var modal = document.getElementById(id);
    modal.classList.add('scale-up');
    
    setTimeout(()=>{
        modal.classList.remove('open'); 
        modal.classList.remove('scale-up'); 
    }, 150)
}