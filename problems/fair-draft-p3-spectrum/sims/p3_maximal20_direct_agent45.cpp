// Independent finite classification of universal length-20 P3 words.
// Recomputes every directed defect directly from suffix walks at each node;
// does not use the incremental (u,d) state of maximal20_agent45.cpp.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;

using Triple = array<int,3>;
using Defects = array<int,4>;
constexpr int M=20;
const array<pair<char,char>,4> arcs{{{'1','2'},{'2','1'},{'2','3'},{'3','2'}}};
set<string> answers;
uint64_t nodes=0, retained=0;

int direct_defect(const string& word, char observer, char target) {
    int last=-1;
    for(int t=0;t<(int)word.size();++t) if(word[t]==target) last=t;
    vector<int> h(word.size()), suffix(word.size());
    int height=0;
    for(int t=0;t<(int)word.size();++t) {
        if(word[t]==observer) --height;
        if(word[t]==target && t!=last) ++height;
        h[t]=height;
    }
    for(int t=(int)word.size()-1;t>=0;--t)
        suffix[t]=t+1==(int)word.size()?h[t]:max(h[t],suffix[t+1]);
    int defect=0;
    for(int t=0;t<(int)word.size();++t)
        defect+=(word[t]==observer || word[t]==target)?h[t]:suffix[t];
    return defect;
}

Defects direct_defects(const string& word) {
    Defects d{};
    for(int i=0;i<4;++i) d[i]=direct_defect(word,arcs[i].first,arcs[i].second);
    return d;
}

bool edge_counts(int a,int b) {
    int p=min(a,b),q=max(a,b);
    // Both formulas are necessary, independent chronological/top-rank profiles.
    if((q-1)*(2*M-2*p-q+2)>p*(2*M-p+1)) return false;
    return 3*(p+q)*(p+q+1)<=2*M*(M+1)+6*M;
}

void search(const string& suffix, Triple rem, Triple total) {
    ++nodes;
    const int k=suffix.size();
    const Defects d=direct_defects(suffix);
    array<bool,3> seen{};
    for(int a=0;a<3;++a) seen[a]=rem[a]<total[a];
    if(seen[0]&&seen[1]&&d[0]+d[1]>0) return;
    if(seen[1]&&seen[2]&&d[2]+d[3]>0) return;
    for(int i=0;i<4;++i) {
        int o=arcs[i].first-'1',t=arcs[i].second-'1';
        int p=rem[o],q=rem[t]-(seen[t]?0:1);
        q=max(q,0);
        int minimum_future=q*(2*k+q+1)/2-p*(2*M-p+1)/2;
        if(d[i]+minimum_future>0) return;
    }
    ++retained;
    if(k==M) {
        for(int x:d) if(x>0) return;
        if(d!=Defects{}) throw runtime_error("nonzero terminal defect");
        if(!answers.insert(suffix).second) throw runtime_error("duplicate word");
        return;
    }
    for(int a=0;a<3;++a) if(rem[a]) {
        if(total[0]==total[2] && a==2 && !seen[0]) continue;
        Triple next=rem;
        --next[a];
        search(char('1'+a)+suffix,next,total);
    }
}

int main() {
    vector<Triple> cases;
    for(int a=1;a<M;++a) for(int b=1;a+b<M;++b) {
        int c=M-a-b;
        if(a>c || !edge_counts(a,b) || !edge_counts(b,c)) continue;
        cases.push_back({a,b,c});
    }
    if(cases.size()!=9) throw runtime_error("unexpected count census");
    for(auto count:cases) {
        auto before=answers.size();
        search("",count,count);
        cout<<"counts "<<count[0]<<','<<count[1]<<','<<count[2]
            <<" canonical_words "<<answers.size()-before<<'\n';
    }
    if(answers.size()!=32) throw runtime_error("unexpected canonical count");
    for(const string& word:answers) cout<<"WORD "<<word<<'\n';
    cout<<"PASS canonical="<<answers.size()<<" labeled="<<2*answers.size()
        <<" direct_nodes="<<nodes<<" retained_nodes="<<retained<<'\n';
}
