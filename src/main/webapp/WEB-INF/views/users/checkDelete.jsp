<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CheckDelete</title>
<style>
    /* 배경 오버레이 (회색 투명 배경) */
    .overlay {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0, 0, 0, 0.5); /* 회색 배경 */
      display: flex;
      justify-content: center;
      align-items: center;
      z-index: 100;
    }

    /* 모달 창 */
    .modal {
      background: white;
      padding: 20px;
      border-radius: 8px;
      text-align: center;
      box-shadow: 0 2px 10px rgba(0,0,0,0.3);
    }

    button {
      margin: 10px;
      padding: 8px 16px;
    }

  </style>
</head>
<body>
<button id="openModalBtn">버튼 클릭</button>

  <script>
  	const openModalBtn = document.getElementById('openModalBtn');
  	openModalBtn.addEventListener('click',function() {
  		const overlay = document.createElement('div');
  		overlay.className = "overlay";
  		
  		const modal = document.createElement('div')
  		modal.className = "modal";
  		
  		const message = document.createElement('p')
  		message.innerHTML = "정말로 삭제 하시겠습니까?";
  		
  		const ok = document.createElement('button')
  		ok.innerHTML = "확인";
  		ok.className = "ok";
  		ok.addEventListener('click', function() {
  			alert("삭제 되었습니다")
  			document.body.removeChild(overlay);
  		})
  		
  		const cancel = document.createElement('button')
  		cancel.innerHTML = "취소"
  		cancel.addEventListener('click', function() {
  			document.body.removeChild(overlay);
  		})
  		
  		document.body.appendChild(overlay);
  		overlay.appendChild(modal);
  		modal.appendChild(message);
  		modal.appendChild(ok);
  		modal.appendChild(cancel);
  	})
  </script>

</body>
</html>





