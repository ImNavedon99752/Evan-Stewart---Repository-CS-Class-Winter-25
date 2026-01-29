booktable = {}
Books = {}
function split(str, sep)
    local result = {}
    local current = ""
    for i = 1, str do
        local c = str:sub(i,i)
        if c == sep then
            table.insert(result, current)
            current = ""
        else
            current = current .. c
        end
    end
    table.insert(result, current)
    return result
end
       
              
   
function importBooks(filename)
    local file = io.open(filename,"r")
    if not file then
        print("Cannot open file: "..filename)
        return
    end
    while true do
        local line = file:read("*l")
        if line == nil then break end

        while line:sub(1,1) == " " or line:sub(1,1) == "\t" do
            line = line:sub(2)
        end
        while line:sub(#line,#line) == " " or line:sub(#line,#line) == "\t" do
            line = line:sub(1,#line-1)
        end

 if line ~= "" then
            local bookname = ""
            local authorname = ""
            local bookyear = ""
            local parts = split(line,",")
            if #parts >= 3 then
                bookname = parts[1]
                authorname = parts[2]
                bookyear = parts[3]
            else
                 local words = split(line," ")
                local lastWord = words[#words]
                if tonumber(lastWord) then
                    bookyear = lastWord
                    words[#words] = nil
                    local rest = ""
                    for i=1,#words do
                        rest = rest .. words[i]
                        if i ~= #words then rest = rest.." " end
                    end
                    local spacePos = rest:find(" ")
                    if spacePos then
                        bookname = rest:sub(1,spacePos-1)
                        authorname = rest:sub(spacePos+1)
                    else
                        bookname = rest
                        authorname = "Unknown"
                    end
                else
                    bookname = line
                    author = "Unknown"
                    bookyear = "0"
                end
            end

            if tonumber(bookyear) then
                table.insert(Books,{bookname=bookname, authorname=authorname, releasedate=bookyear})
            else
                table.insert(Books,{bookname=bookname, authorname=authorname, releasedate="0"})
            end
        end
end
 file:close()
end

function addBook()
    print("NEW title:")
    local bookname = io.read()
    print("NEW author:")
    local authorname = io.read()
    print("NEW publication year:")
    local bookyear = io.read()
    table.insert(Books,{bookname=bookname, authorname=authorname, releasedate=bookyear})
    print("Book added: "..bookname)
end
function removeBook()
    print("Enter book title to remove:")
    local bookname = io.read()
    local found = false
    for i=1,#Books do
        if Books[i].bookname:lower() == bookname:lower() then
            table.remove(Books,i)
            print("Book removed from library: "..bookname)
            found = true
            break
        end
    end
    if not found then
        print("Not found: "..bookname)
    end
end
function searchBooks(input)
    local found = false
    input = input:lower()
    for i=1,#Books do
        local t = Books[i].bookname:lower()
        local a = Books[i].authorname:lower()
        local y = Books[i].releasedate:lower()
        if t == input or a == input or y == input then
            print("Title: "..Books[i].bookname)
            print("Author: "..Books[i].authorname)
            print("Publication: "..Books[i].releasedate)
            print("-----")
            found = true
        end
    end
    if not found then
        print("No books found.")
    end
end
importBooks("babahekian_books.csv")
while true do
    print("\n^^^^^Type the following commands - find book, add, remove, or stop:^^^^^")
    local choice = io.read()
    choice = choice:lower()

    if choice == "find book" then
        print("Provide Title, Author, or Date:")
        local input = io.read()
        searchBooks(input)

    elseif choice == "add" then
        addBook()

    elseif choice == "remove" then
        removeBook()

    elseif choice == "stop" then
        print("Library closed")
        break
    else
        print("ERROR: Invalid command.")
    end
end