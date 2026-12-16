/*
 * 1. 목적
 *    상품 목록 화면의 필터 조작 처리
 *
 * 2. 입력
 *    선택한 카테고리·필터와 사용자 이벤트
 *
 * 3. 주요 기능
 *    검색 옵션 표시와 페이지 조작
 */

document.addEventListener("DOMContentLoaded", () => {
    const categorySelect = document.getElementById("categoryFilter");

    if (!categorySelect) {
        return;
    }

    const categoryFields = [
        ...document.querySelectorAll("[data-category-field]"),
    ];

    // 선택한 부품에 해당하는 필터만 표시
    function updateCategoryFields() {
        const selectedCategory = categorySelect.value;

        categoryFields.forEach((field) => {
            const isActive =
                selectedCategory !== ""
                && field.dataset.categoryField === selectedCategory;

            field.hidden = !isActive;

            field
                .querySelectorAll("[data-category-input]")
                .forEach((input) => {
                    input.disabled = !isActive;

                    if (!isActive) {
                        input.value = "";
                    }
                });
        });
    }

    categorySelect.addEventListener(
        "change",
        updateCategoryFields,
    );

    updateCategoryFields();
});
