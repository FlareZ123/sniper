// Exact unlabeled connected high-graph enumeration for the odd WOWII residue.
// Standard C++17 only. Every canonical key is obtained by permutations within
// invariant color-refinement cells; no probabilistic hash is used as identity.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <vector>
#include <atomic>
#include <omp.h>
using namespace std;
using U=uint64_t;
using G=array<unsigned,11>;
int pc(unsigned a){return __builtin_popcount(a);}
G decode(U z,int n){G g{};int b=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,b++)if((z>>b)&1){g[u]|=1u<<v;g[v]|=1u<<u;}return g;}
U code(const G&g,const vector<int>&p){U z=0;int b=0;for(size_t i=0;i<p.size();i++)for(size_t j=i+1;j<p.size();j++,b++)if(g[p[i]]&(1u<<p[j]))z|=U(1)<<b;return z;}
U canon(const G&g,int n){
    array<int,11> c{}, nc{}, order{};array<U,11> key{};
    for(int u=0;u<n;u++)c[u]=pc(g[u]),order[u]=u;
    for(;;){
        for(int u=0;u<n;u++){
            U k=U(c[u])<<44;
            for(int v=0;v<n;v++)if(g[u]&(1u<<v))k+=U(1)<<(4*c[v]);
            key[u]=k;
        }
        sort(order.begin(),order.begin()+n,[&](int a,int b){return key[a]<key[b];});
        int q=0;for(int i=0;i<n;i++){if(i&&key[order[i]]!=key[order[i-1]])q++;nc[order[i]]=q;}
        bool same=true;for(int i=0;i<n;i++)if(nc[i]!=c[i])same=false;
        c=nc;if(same)break;
    }
    vector<vector<int>> cells(c[order[n-1]]+1);
    for(int u=0;u<n;u++)cells[c[u]].push_back(u);
    vector<int> p;U best=~U(0);
    function<void(size_t)> rec=[&](size_t k){
        if(k==cells.size()){best=min(best,code(g,p));return;}
        auto &a=cells[k];bool twins=true;
        for(size_t j=1;j<a.size();j++)if((g[a[0]]^g[a[j]])&~((1u<<a[0])|(1u<<a[j])))twins=false;
        do {p.insert(p.end(),a.begin(),a.end());rec(k+1);p.resize(p.size()-a.size());if(twins)break;} while(next_permutation(a.begin(),a.end()));
    };rec(0);return best;
}
vector<U> next_level(const vector<U>&prev,int n){
    vector<U> out;out.reserve(prev.size()*size_t((1<<(n-1))-1));
    for(U z:prev){G g=decode(z,n-1);for(unsigned m=1;m<(1u<<(n-1));m++){
        G a=g;a[n-1]=m;for(int u=0;u<n-1;u++)if(m&(1u<<u))a[u]|=1u<<(n-1);
        out.push_back(canon(a,n));
    }}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;
}
struct Stats{U n=0,label=0,highonly=0,cut=0,marker=0,distinct=0,exact=0,leaf=0;};
// Compute 2-domination feasibility for high-only complement D at fixed l.
bool feasible(const G&g,int n,unsigned D,const array<int,11>&l){
    for(int u=0;u<n;u++)if(!(D&(1u<<u))&&pc(g[u]&D)+l[u]<2)return false;
    return true;
}
int max_rem(const G&g,int n,const vector<unsigned>&M,const array<int,11>&l,int K){
    unsigned univ=(1u<<n)-1;
    // All D are checked; a result>K rejects the candidate immediately.
    int best=0;
    for(unsigned D=0;D<=univ;D++){
        int x=n-pc(D);for(unsigned m:M)if((m&D)==m)x++;
        if(x<=best)continue;
        if(feasible(g,n,D,l)){best=x;if(best>K)return best;}
    }return best;
}
struct Def { unsigned D,zero,one; int sz; };
vector<Def> deficits(const G&g,int n,int K,int cap){
    vector<Def> out; unsigned univ=(1u<<n)-1;
    for(int sz=0;sz<=n-K+cap-1;sz++)for(unsigned D=0;D<=univ;D++)if(pc(D)==sz){
        unsigned zero=0,one=0;
        for(int u=0;u<n;u++)if(!(D&(1u<<u))){int d=pc(g[u]&D);if(!d)zero|=1u<<u;else if(d==1)one|=1u<<u;}
        out.push_back({D,zero,one,sz});
    }return out;
}
bool over(const vector<Def>&ds,int n,int K,const vector<unsigned>&M,const array<int,11>&l){
    unsigned one=0,two=0;for(int u=0;u<n;u++){if(l[u]>=1)one|=1u<<u;if(l[u]>=2)two|=1u<<u;}
    for(auto d:ds){int x=n-d.sz;if(x+int(M.size())<=K)break;
        if((d.zero&~two)||(d.one&~one))continue;
        for(unsigned m:M)if((m&d.D)==m)x++;
        if(x>K)return true;
    }return false;
}
void test(U z,int n,Stats&s){
    ++s.n;G g=decode(z,n);int K=(n+1)/2,J=K-1;unsigned univ=(1u<<n)-1;
    array<int,11> t{},t0{},lo{};
    for(int u=0;u<n;u++){
        unsigned b=g[u];int a=0;
        while(b){int v=__builtin_ctz(b);b&=b-1;a+=pc(g[u]&g[v]);}assert(a%2==0);t[u]=a/2;
        t0[u]=t[u];
    }
    // At most two triangle groups at a high vertex in any odd maximum-cut profile.
    auto ts=t;sort(ts.begin(),ts.begin()+n);for(int i=0;i<n;i++)if(ts[i]+2<i+2)return;
    int sum=0;for(int u=0;u<n;u++)sum+=t[u];if(sum+2*((3*K+3)/4)<n*(n+3)/2)return;
    ++s.label;
    for(unsigned D=0;D<=univ;D++)if(pc(D)==K-2&&feasible(g,n,D,lo))return;
    ++s.highonly;
    // Use maximum cut of H. Any unbalanced maximum cut rules out a failure.
    int maxcut=-1;unsigned A=0;bool unbal=false;
    for(unsigned X=0;X<=univ;X++)if(X&1){
        int c=0;for(int u=0;u<n;u++)if(X&(1u<<u))c+=pc(g[u]&~X);
        int x=pc(X);if(c>maxcut){maxcut=c;A=x==K?X:univ^X;unbal=x!=K&&x!=J;}
        else if(c==maxcut&&x!=K&&x!=J)unbal=true;
    }
    if(unbal)return;
    assert(pc(A)==K);unsigned B=univ^A; ++s.cut;
    auto ds=deficits(g,n,K,(3*K+3)/4);
    // In a balanced maximum cut of H, triangle groups are crossing edges,
    // plus at most one A-A edge or loop in A. The crossing groups form a
    // matching except for one possible double at B (only if no addable group).
    vector<unsigned> addable{0};
    for(int u=0;u<n;u++)if(A&(1u<<u)){
        addable.push_back(1u<<u);
        for(int v=u+1;v<n;v++)if((A&(1u<<v))&&(g[u]&(1u<<v)))addable.push_back((1u<<u)|(1u<<v));
    }
    vector<int> av;for(int u=0;u<n;u++)if(A&(1u<<u))av.push_back(u);
    for(unsigned bonus:addable){
        vector<unsigned> M;
        array<int,11> degB{};
        t=t0;lo.fill(0);
        if(bonus){M.push_back(bonus);for(int u=0;u<n;u++)if(bonus&(1u<<u)){t[u]++;lo[u]+=pc(bonus)==1?2:1;}}
        function<void(size_t,bool)> rec=[&](size_t j,bool doubled){
            if(j==av.size()){
                int m=M.size();if(!m)return;
                int r=0;for(unsigned x:M)if(pc(x)==2){bool iso=true;for(unsigned y:M)if(x!=y&&(x&y))iso=false;if(iso)r++;}
                if(3*m+r>3*K)return;
                ++s.marker;
                unsigned seen=0; // counts <= 57 for n<=11, use uint64_t below.
                (void)seen; U vals=0;
                for(int u=0;u<n;u++){if(t[u]<2||(vals&(U(1)<<t[u])))return;vals|=U(1)<<t[u];}
                ++s.distinct;
                if(over(ds,n,K,M,lo))return;
                ++s.exact;
                // The reduced witness has exactly one leaf at some high vertex.
                for(int u=0;u<n;u++){
                    lo[u]++;
                    if(!over(ds,n,K,M,lo)){++s.leaf;cout<<"COUNTEREXAMPLE h="<<n<<" H="<<z<<" groups";for(auto x:M)cout<<" "<<x;cout<<" leaf="<<u<<"\n";exit(2);}lo[u]--;
                }
                return;
            }
            int u=av[j];
            auto validA=[&](){if(t[u]<2)return false;for(size_t i=0;i<j;i++)if(t[av[i]]==t[u])return false;return true;};
            if(validA())rec(j+1,doubled);
            unsigned poss=g[u]&B;
            while(poss){int v=__builtin_ctz(poss);poss&=poss-1;
                if(degB[v]>=2||(degB[v]&&(bonus||doubled)))continue;
                bool db=doubled||degB[v];degB[v]++;M.push_back((1u<<u)|(1u<<v));t[u]++;t[v]++;lo[u]++;lo[v]++;
                if(validA())rec(j+1,db);lo[u]--;lo[v]--;t[u]--;t[v]--;M.pop_back();degB[v]--;
            }
        };rec(0,false);
    }
}
array<int,11> triangles(const G&g,int n){array<int,11> t{};for(int u=0;u<n;u++){unsigned b=g[u];while(b){int v=__builtin_ctz(b);b&=b-1;t[u]+=pc(g[u]&g[v]);}t[u]/=2;}return t;}
bool potential(const G&g,int n,const array<int,11>&t,int target){
    // There are target-n unknown vertices. Each old vertex's future high
    // triangle count is bounded by the current count plus d*unknown+C(unknown,2).
    int r=target-n,lowdeg=0;array<int,11> caps{};
    for(int u=0;u<n;u++){int d=pc(g[u]);lowdeg+=(d+r<=2);caps[u]=t[u]+d*r+r*(r-1)/2+2;}
    if(lowdeg>2)return false;
    sort(caps.begin(),caps.begin()+n);for(int i=0;i<n;i++)if(caps[i]<i+2)return false;
    return true;
}
G extend(const G&g,int n,unsigned m){G a=g;a[n]=m;for(int u=0;u<n;u++)if(m&(1u<<u))a[u]|=1u<<n;return a;}
array<int,11> ext_tri(const G&g,int n,const array<int,11>&t,unsigned m){auto s=t;int d=0;unsigned b=m;while(b){int u=__builtin_ctz(b);b&=b-1;int k=pc(g[u]&m);s[u]+=k;d+=k;}s[n]=d/2;return s;}
vector<U> parent10(const vector<U>&prev){
    int nt=omp_get_max_threads();vector<vector<U>> pieces(nt);U raw=0,kept=0;
    #pragma omp parallel for schedule(dynamic,128) reduction(+:raw,kept)
    for(size_t j=0;j<prev.size();j++){
        G g=decode(prev[j],9);auto t=triangles(g,9);
        if(!potential(g,9,t,11))continue;
        auto &out=pieces[omp_get_thread_num()];
        for(unsigned m=1;m<(1u<<9);m++){
            ++raw;auto a=extend(g,9,m);auto s=ext_tri(g,9,t,m);
            if(!potential(a,10,s,11))continue;
            ++kept;out.push_back(canon(a,10));
        }
    }
    cout<<"parent raw="<<raw<<" potential="<<kept<<endl;
    vector<U> out;out.reserve(kept);for(auto &p:pieces){out.insert(out.end(),p.begin(),p.end());vector<U>().swap(p);}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());
    cout<<"parent canonical="<<out.size()<<endl;return out;
}
vector<U> final11(const vector<U>&parents){
    int nt=omp_get_max_threads();vector<vector<U>> pieces(nt);U viable=0,allowed=0,labels=0;
    #pragma omp parallel for schedule(dynamic,128) reduction(+:viable,allowed,labels)
    for(size_t j=0;j<parents.size();j++){
        G g=decode(parents[j],10);auto t=triangles(g,10);array<unsigned char,1024> bad{};bool impossible=false;
        // If D has three old vertices, D+new is a possible 2-dominating set.
        // If all outside old vertices have >=1 old neighbor in D, forbid
        // adjacency of the new vertex to every vertex deficient by one.
        for(unsigned D=0;D<1024;D++)if(pc(D)==3){
            unsigned one=0;bool zero=false;
            for(int u=0;u<10;u++)if(!(D&(1u<<u))){int k=pc(g[u]&D);if(!k){zero=true;break;}if(k==1)one|=1u<<u;}
            if(!zero){if(!one){impossible=true;break;}bad[one]=1;}
        }
        if(impossible)continue;
        // If D has four old vertices and already 2-dominates the old graph,
        // forbid any two neighbors of the new vertex inside D.
        for(unsigned D=0;D<1024;D++)if(pc(D)==4){
            bool good=true;for(int u=0;u<10;u++)if(!(D&(1u<<u))&&pc(g[u]&D)<2){good=false;break;}
            if(good){unsigned x=D;while(x){unsigned a=x&-x;x-=a;unsigned y=x;while(y){unsigned b=y&-y;y-=b;bad[a|b]=1;}}}
        }
        for(int b=0;b<10;b++)for(unsigned m=0;m<1024;m++)if(m&(1u<<b))bad[m]|=bad[m^(1u<<b)];
        ++viable;auto &out=pieces[omp_get_thread_num()];
        for(unsigned m=1;m<1024;m++)if(!bad[m]){
            ++allowed;auto a=extend(g,10,m);auto s=ext_tri(g,10,t,m);
            if(!potential(a,11,s,11))continue;
            int sum=0;for(int x:s)sum+=x;
            if(sum+8<77)continue;
            ++labels;out.push_back(canon(a,11));
        }
    }
    cout<<"final viable_parents="<<viable<<" allowed_extensions="<<allowed<<" labels="<<labels<<endl;
    vector<U> out;out.reserve(labels);for(auto &p:pieces){out.insert(out.end(),p.begin(),p.end());vector<U>().swap(p);}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());
    cout<<"final canonical="<<out.size()<<endl;return out;
}
int main(int argc,char**argv){
    int h=argc>1?atoi(argv[1]):9;assert(h>=3&&h<=11&&h%2==1);
    vector<U> gs{0};
    for(int n=2;n<=min(h,9);n++){gs=next_level(gs,n);cout<<"connected "<<n<<" "<<gs.size()<<endl;}
    if(h==11){auto ps=parent10(gs);gs=final11(ps);}
    Stats s;for(U z:gs)test(z,h,s);
    cout<<"tested="<<s.n<<" label="<<s.label<<" highonly="<<s.highonly<<" cut="<<s.cut<<" marker="<<s.marker<<" distinct="<<s.distinct<<" exact="<<s.exact<<" leaf="<<s.leaf<<"\n";
}
