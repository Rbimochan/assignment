document.addEventListener('DOMContentLoaded', () => {
    mermaid.initialize({ startOnLoad: false, theme: 'default' });

    const nav = document.getElementById('nav');
    const main = document.getElementById('main-content');

    // Convert PROJECT_DATA object to array
    const parts = Object.keys(PROJECT_DATA).map(key => ({
        id: key,
        ...PROJECT_DATA[key]
    }));

    // Create Navigation and content containers
    parts.forEach((part, index) => {
        // Nav Button
        const btn = document.createElement('button');
        btn.className = 'nav-btn';
        btn.textContent = part.title;
        btn.dataset.target = part.id;
        if (index === 0) btn.classList.add('active');

        btn.addEventListener('click', () => switchTab(part.id));
        nav.appendChild(btn);

        // Content Section
        const section = document.createElement('div');
        section.id = part.id;
        section.className = 'content-section';
        if (index === 0) section.classList.add('active');

        // Render Content based on type
        let htmlContent = '';

        if (part.type === 'markdown') {
            htmlContent = `<div class="markdown-body">${marked.parse(part.content)}</div>`;
        } else if (part.type === 'sql' || part.type === 'javascript') {
            htmlContent = `<pre><code class="language-${part.type}">${escapeHtml(part.content)}</code></pre>`;
        } else {
            htmlContent = `<pre>${part.content}</pre>`;
        }

        section.innerHTML = htmlContent;
        main.appendChild(section);
    });

    // Post-render processing (Mermaid, Highlight.js)
    renderDiagrams();
    hljs.highlightAll();

    function switchTab(id) {
        // Update Buttons
        document.querySelectorAll('.nav-btn').forEach(b => {
            b.classList.toggle('active', b.dataset.target === id);
        });

        // Update Sections
        document.querySelectorAll('.content-section').forEach(s => {
            s.classList.toggle('active', s.id === id);
        });
    }

    async function renderDiagrams() {
        const mermaids = document.querySelectorAll('.mermaid');
        mermaids.forEach(async (element, index) => {
            // Mermaid might already be rendered by marked.js if we are lucky, 
            // but marked usually just leaves the code block text.
            // We need to find code blocks with language-mermaid and replace them.
        });

        // Re-scan for mermaid blocks rendered by marked
        // marked renders: <pre><code class="language-mermaid">...</code></pre>
        const codeBlocks = document.querySelectorAll('code.language-mermaid');
        for (const block of codeBlocks) {
            const content = block.textContent;
            const pre = block.parentElement;
            const div = document.createElement('div');
            div.className = 'mermaid';
            div.textContent = content;
            pre.replaceWith(div);
        }

        // Now tell mermaid to render
        await mermaid.run({
            querySelector: '.mermaid'
        });
    }

    function escapeHtml(unsafe) {
        return unsafe
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#039;");
    }
});
