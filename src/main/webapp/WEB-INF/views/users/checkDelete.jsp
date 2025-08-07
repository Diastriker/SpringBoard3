<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CheckDelete</title>
<style>
    /* 배경 오버레이 (회색 투명 배경) */
    .modal-overlay {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0, 0, 0, 0.5); /* 회색 배경 */
      display: flex;
      justify-content: center;
      align-items: center;
      z-index: 1000;
    }

    /* 모달 창 */
    .modal {
      background: white;
      padding: 20px;
      border-radius: 8px;
      text-align: center;
      box-shadow: 0 2px 10px rgba(0,0,0,0.3);
    }

    .modal button {
      margin: 10px;
      padding: 8px 16px;
    }
  </style>
</head>
<body>
<button id="openModalBtn">버튼 클릭</button>

  <script>
    const openModalBtn = document.getElementById("openModalBtn");

    openModalBtn.addEventListener("click", function () {
      // 오버레이 생성
      const overlay = document.createElement("div");
      overlay.className = "modal-overlay";

      // 모달 내용 생성
      const modal = document.createElement("div");
      modal.className = "modal";

      const message = document.createElement("p");
      message.textContent = "정말로 실행하시겠습니까?";

      const confirmBtn = document.createElement("button");
      confirmBtn.textContent = "확인";
      confirmBtn.onclick = function () {
        alert("확인되었습니다.");
        document.body.removeChild(overlay); // 엘레멘트를 삭제
      };

      const cancelBtn = document.createElement("button");
      cancelBtn.textContent = "취소";
      cancelBtn.onclick = function () {
        document.body.removeChild(overlay);
      };

      // 모달에 요소들 추가
      modal.appendChild(message);
      modal.appendChild(confirmBtn);
      modal.appendChild(cancelBtn);
      overlay.appendChild(modal);

      // 페이지에 오버레이 추가
      document.body.appendChild(overlay);
    });
  </script>
</body>
</html>