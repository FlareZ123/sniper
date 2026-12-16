// Independent exact-cover and modular-surplus certificate for C(n;1,13).
// C++17; all search and checking uses exact integers, no external solver.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U = uint32_t;
using W = uint64_t;
constexpr U MASK=(1u<<26)-1;
constexpr int L=30;
using Layer=std::unordered_map<U,int>;
void require(bool ok,const char* why){if(!ok) throw std::runtime_error(why);}
int edge(U s,int b,bool reverse=false){
    const std::array<int,4> p=reverse?std::array<int,4>{25,11,12,13}:std::array<int,4>{0,12,13,14};
    int w=b-1;for(int j:p)w+=(s>>j)&1;return w;
}
U move(U s,int b,bool reverse=false){return reverse?((s<<1)&MASK)|U(b):(s>>1)|(U(b)<<25);}
// A column j covers those centers i with j-i in {0,12,13,14,26}.
// Algorithm X on the 30 rows, no scan of all 2^26 binary starts.
struct Covers {
    std::array<U,L+26> col{};
    std::array<std::vector<int>,L> rows;
    std::vector<std::pair<U,U>> pairs;
    Covers(){for(int i=0;i<L;++i)for(int delta:{0,12,13,14,26}){int j=i+delta;col[j]|=1u<<i;rows[i].push_back(j);}for(U c:col)require(c!=0,"unconstrained column");}
    void visit(U remaining,W chosen){
        if(!remaining){pairs.emplace_back(U(chosen&MASK),U(chosen>>L));return;}
        std::vector<int> best;bool first=true;
        for(int i=0;i<L;++i)if(remaining>>i&1){
            std::vector<int> opts;for(int j:rows[i])if((col[j]&remaining)==col[j])opts.push_back(j);
            if(first||opts.size()<best.size()){best=std::move(opts);first=false;}
            if(best.size()<=1)break;
        }
        for(int j:best)visit(remaining^col[j],chosen|(W(1)<<j));
    }
};
void relax(Layer& d,U s,int c){auto it=d.find(s);if(it==d.end()||c<it->second)d[s]=c;}
Layer step(const Layer& d,int k,bool rev){Layer out;for(auto [s,c]:d)for(int b=0;b<2;++b){int w=edge(s,b,rev);if(w>=0&&c+w<=k)relax(out,move(s,b,rev),c+w);}return out;}
// All exact lengths up to 459, in the three residue classes whose
// lower-bound surplus budget is <=9. Only lengths n>30*budget use the
// pigeonhole reduction to a 30-edge zero run.
void finite(const std::vector<std::pair<U,U>>& pairs){
    std::vector<int> ns;for(int n=27;n<=459;++n){int r=n%5;if(r>=1&&r<=3&&n>30*(10-r)&&n<=51*(10-r))ns.push_back(n);}
    std::map<int,int> witness;for(int n:ns)witness[n]=0;
    int m=ns.back()-L;uint64_t totalF=0,totalB=0;
    for(auto [s,t]:pairs){
        std::vector<Layer> f(m+1);f[0][t]=0;for(int l=1;l<=m;++l)f[l]=step(f[l-1],4,false);
        for(const auto& d:f)totalF+=d.size();
        for(int n:ns)if(f[n-L].count(s)&&f[n-L].at(s)<=10-n%5)++witness[n];
        Layer back{{s,0}};
        for(int r=0;r<m&&!back.empty();++r){
            totalB+=back.size();
            for(int n:ns){int l=n-L-r-1;if(l<0)continue;int limit=10-n%5;
                bool hit=false;
                for(auto [u,c]:f[l]){for(int b=0;b<2;++b){int w=edge(u,b);if(w<0)continue;auto it=back.find(move(u,b));if(it!=back.end()&&c+w+it->second<=limit){hit=true;break;}}if(hit)break;}
                if(hit)++witness[n];
            }
            back=step(back,4,true);
        }
    }
    std::cout<<"exact-length search: "<<ns.size()<<" orders, "<<totalF<<" forward entries, "<<totalB<<" backward entries\n";
    for(int r=1;r<=3;++r){std::cout<<"residue "<<r<<" finite failures of proposed lower bound:";int count=0;for(auto [n,w]:witness)if(n%5==r&&w){std::cout<<' '<<n;++count;}if(!count)std::cout<<" none";std::cout<<'\n';}
    require(witness.at(271)==0,"P3846 counterexample");
    for(auto [n,w]:witness)require(w==0,"uniform small-budget finite claim fails");
}
// Dijkstra on (state,length mod 5), integer buckets. Distances <=10
// are exact; same-cost relaxations are processed within the bucket.
Layer residue(U p,int k,bool rev){
    Layer d{{p*5,0}};std::vector<std::vector<U>> q(k+1);q[0].push_back(p*5);
    for(int c=0;c<=k;++c)for(size_t i=0;i<q[c].size();++i){U v=q[c][i];if(d.at(v)!=c)continue;U s=v/5;int r=v%5;
        for(int b=0;b<2;++b){int w=edge(s,b,rev);if(w<0||c+w>k)continue;U u=5*move(s,b,rev)+(r+1)%5;auto it=d.find(u);if(it==d.end()||it->second>c+w){d[u]=c+w;q[c+w].push_back(u);}}
    }
    return d;
}
void modular(U p){
    const int K=10;auto f=residue(p,K,false),b=residue(p,K,true);
    std::array<int,5> best;best.fill(999);
    for(auto [u,c]:f){U s=u/5;int r=u%5;if(s==p)best[r]=std::min(best[r],c);
        for(int a=0;a<2;++a){int w=edge(s,a);if(w<0)continue;U t=move(s,a);for(int j=0;j<5;++j){auto it=b.find(5*t+j);if(it!=b.end())best[(r+1+j)%5]=std::min(best[(r+1+j)%5],c+w+it->second);}}
    }
    std::cout<<"modular budget 10: "<<f.size()<<" forward, "<<b.size()<<" backward; bridge minima:";for(int v:best)std::cout<<' '<<v;std::cout<<'\n';
    require(best[0]==0&&best[1]==14&&best[2]==13&&best[3]==12&&best[4]>21,"modular minima");
}
// Check the explicit upper-bound patterns directly for a representative
// n of each residue; proof of all n>=30 is the fixed boundary calculation.
void upper(){for(int n=30;n<35;++n){int r=n%5;std::unordered_set<int>d;for(int i=0;i<n;i+=5)d.insert(i);if(r==1){d.insert(4);d.insert(9);}if(r==2||r==3){d.insert(5-r);d.insert(10-r);}if(r==4){for(int i:{3,8,n-12,n-7,n-2})d.insert(i);}int expected=(n-r)/5+(r==0?0:r==4?6:3);require(int(d.size())==expected,"upper size");for(int i=0;i<n;++i){bool yes=false;for(int j:{0,1,-1,13,-13})yes|=d.count((i+j+n)%n)!=0;require(yes,"upper uncovered");}}}
int main(){
    Covers c;c.visit((1u<<L)-1,0);std::sort(c.pairs.begin(),c.pairs.end());require(c.pairs.size()==855,"exact cover count");
    std::unordered_set<U> starts,ends,phase;for(int r=0;r<5;++r){U p=0;for(int j=r;j<26;j+=5)p|=1u<<j;phase.insert(p);}
    int maxFinite=0,periodic=0;
    for(auto [s,t]:c.pairs){require(starts.insert(s).second&&ends.insert(t).second,"zero transition not injective");U v=s;for(int i=0;i<L;++i){int b=-edge(v,0);require(b>=0&&b<=1,"invalid exact cover");v=move(v,b);}require(v==t,"end mismatch");
        if(phase.count(s)){++periodic;require(phase.count(t),"phase end");continue;}
        int len=L;while(true){int b=-edge(v,0);if(b<0)break;require(b<=1,"zero edge");v=move(v,b);++len;require(len<=50,"unexpected 51-edge nonphase run");}
        maxFinite=std::max(maxFinite,len);
    }
    require(periodic==5&&maxFinite==50,"zero classification");
    // The five phase states form one 5-cycle.
    U p=0;for(int j=0;j<26;j+=5)p|=1u<<j;U v=p;std::unordered_set<U> visited;
    for(int i=0;i<5;++i){require(phase.count(v)&&visited.insert(v).second,"phase cycle");int b=-edge(v,0);require(b>=0&&b<=1,"phase edge");v=move(v,b);}require(v==p,"phase closure");
    std::cout<<"zero-run exact covers: "<<c.pairs.size()<<"; periodic "<<periodic<<"; max finite "<<maxFinite<<'\n';
    upper();finite(c.pairs);modular(p);std::cout<<"PASS P3846 and uniform residue-class formula\n";
}
