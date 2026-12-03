// Exact, solver-free certificate for the sharp path-overlap/locality theorem.
// g++ -O3 -std=c++17 sharp_path_overlap_agent6.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <tuple>
#include <vector>
using namespace std;
using U=uint32_t;
void req(bool ok){if(!ok)throw runtime_error("certificate failure");}
int pc(U x){return __builtin_popcount(x);}
int bit(U x){return __builtin_ctz(x);}

namespace weighted {
// P and Q have s common vertices and d=s+1 gaps apiece, including tails.
// A template chooses a simple sequence of common vertices, internal gap edges,
// and two distinct unused endpoint gaps (or none).  A zero-length internal
// gap is still a valid edge, and zero endpoint gaps add no vertices.
int s,d; vector<pair<int,int>> adj[6]; vector<int> inc[6];
set<tuple<U,U,int>> T; // used-gap mask, endpoint-gap mask, common count
void dfs(int first,int last,U vis,U edges,int c){
    for(int a:inc[first])if(a<0||!(edges>>a&1))
        for(int b:inc[last])if((b<0||!(edges>>b&1))&&(b<0||b!=a)){
            U e=(a<0?0:1u<<a)|(b<0?0:1u<<b); T.emplace(edges|e,e,c);
        }
    for(auto [v,i]:adj[last])if(!(vis>>v&1))dfs(first,v,vis|1u<<v,edges|1u<<i,c+1);
}
vector<vector<int>> reps(int s){
    vector<vector<int>> ans;set<vector<int>> seen;vector<int> p(s);iota(p.begin(),p.end(),0);
    do{if(seen.count(p))continue;ans.push_back(p);vector<vector<int>> q{p};seen.insert(p);
        for(size_t i=0;i<q.size();i++){auto a=q[i],b=a,c=a;reverse(a.begin(),a.end());
            for(int&x:b)x=s-1-x;for(int j=0;j<s;j++)c[q[i][j]]=j;
            for(auto& x:{a,b,c})if(seen.insert(x).second)q.push_back(x);}
    }while(next_permutation(p.begin(),p.end()));return ans;
}
void prep(vector<int> p){
    for(int i=0;i<s;i++){adj[i].clear();inc[i]={-1};}T.clear();
    for(int j=0;j<2;j++){vector<int>w(s);iota(w.begin(),w.end(),0);if(j)w=p;
        for(int k=0;k<d;k++){int z=j*d+k;
            if(k==0)inc[w[0]].push_back(z);else if(k==s)inc[w.back()].push_back(z);
            else{int x=w[k-1],y=w[k];inc[x].push_back(z);inc[y].push_back(z);
                adj[x].emplace_back(y,z);adj[y].emplace_back(x,z);}}}
    for(int x=0;x<s;x++)dfs(x,x,1u<<x,0,1);
}
// Residual exact duals. Key: s, permutation-representative index, positive
// P gap mask, positive Q gap mask (unshifted).  Then type (1 upper bound on
// a, 0 infeasibility), positive scale, signed equality multiplier, term count,
// followed by pairs (used positive gap mask, nonnegative multiplier).
const char* dual_data=R"CERT(
4 0 4 9 1 1 1 2 260 1 36 1
4 0 4 10 1 1 1 2 260 1 68 1
4 0 4 17 1 1 1 2 516 1 36 1
4 0 4 18 1 1 1 2 516 1 68 1
4 0 9 4 1 1 2 2 136 1 129 1
4 0 10 4 1 1 2 2 136 1 130 1
4 0 17 4 1 1 2 2 144 1 129 1
4 0 18 4 1 1 2 2 144 1 130 1
5 0 4 9 1 1 1 2 516 1 68 1
5 0 4 10 1 1 1 2 516 1 132 1
5 0 4 11 1 1 1 2 516 1 196 1
5 0 4 17 1 1 1 2 1028 1 68 1
5 0 4 18 1 1 1 2 1028 1 132 1
5 0 4 19 1 1 1 2 1028 1 196 1
5 0 4 33 1 1 1 2 2052 1 68 1
5 0 4 34 1 1 1 2 2052 1 132 1
5 0 4 35 1 1 1 2 2052 1 196 1
5 0 8 17 1 1 1 2 1032 1 72 1
5 0 8 18 1 1 1 2 1032 1 136 1
5 0 8 20 1 1 1 2 1032 1 264 1
5 0 8 33 1 1 1 2 2056 1 72 1
5 0 8 34 1 1 1 2 2056 1 136 1
5 0 8 36 1 1 1 2 2056 1 264 1
5 0 8 49 1 1 1 2 3080 1 72 1
5 0 8 50 1 1 1 2 3080 1 136 1
5 0 8 52 1 1 1 2 3080 1 264 1
5 0 9 4 1 1 2 2 264 1 257 1
5 0 10 4 1 1 2 2 264 1 258 1
5 0 11 4 1 1 2 2 264 1 259 1
5 0 17 4 1 1 2 2 272 1 257 1
5 0 17 8 1 1 2 2 528 1 513 1
5 0 18 4 1 1 2 2 272 1 258 1
5 0 18 8 1 1 2 2 528 1 514 1
5 0 19 4 1 1 2 2 272 1 259 1
5 0 20 8 1 1 2 2 528 1 516 1
5 0 33 4 1 1 2 2 288 1 257 1
5 0 33 8 1 1 2 2 544 1 513 1
5 0 34 4 1 1 2 2 288 1 258 1
5 0 34 8 1 1 2 2 544 1 514 1
5 0 35 4 1 1 2 2 288 1 259 1
5 0 36 8 1 1 2 2 544 1 516 1
5 0 49 8 1 1 2 2 560 1 513 1
5 0 50 8 1 1 2 2 560 1 514 1
5 0 52 8 1 1 2 2 560 1 516 1
5 1 4 9 1 1 1 2 516 1 68 1
5 1 4 10 1 1 1 2 516 1 132 1
5 1 4 11 1 1 1 2 516 1 196 1
5 1 4 17 1 1 1 2 1028 1 68 1
5 1 4 18 1 1 1 2 1028 1 132 1
5 1 4 19 1 1 1 2 1028 1 196 1
5 1 4 33 1 1 1 2 2052 1 68 1
5 1 4 34 1 1 1 2 2052 1 132 1
5 1 4 35 1 1 1 2 2052 1 196 1
5 1 9 4 1 1 2 2 264 1 257 1
5 1 10 4 1 1 2 2 264 1 258 1
5 1 11 4 1 1 2 2 264 1 259 1
5 1 17 4 1 1 2 2 272 1 257 1
5 1 18 4 1 1 2 2 272 1 258 1
5 1 19 4 1 1 2 2 272 1 259 1
5 1 33 4 1 1 2 2 288 1 257 1
5 1 34 4 1 1 2 2 288 1 258 1
5 1 35 4 1 1 2 2 288 1 259 1
5 17 45 49 0 3 3 5 3073 1 2120 1 2084 1 1128 1 1093 1
5 17 45 53 0 5 3 5 3329 1 2376 1 2340 1 1384 1 1349 1
5 18 32 33 1 1 1 2 2080 1 96 1
5 18 33 32 1 1 2 2 2080 1 2049 1
)CERT";
struct Dual{int type,scale,mu;vector<pair<U,int>> terms;};
map<array<int,4>,Dual> duals(){map<array<int,4>,Dual> out;istringstream in(dual_data);int a,b,c,e,k;
    while(in>>a>>b>>c>>e){Dual z;req(bool(in>>z.type>>z.scale>>z.mu>>k));
        req(k>0&&z.scale>0&&(z.type==0||z.type==1));
        for(int i=0;i<k;i++){U u;int v;req(bool(in>>u>>v));req(v>=0);z.terms.emplace_back(u,v);}
        req(out.emplace(array<int,4>{a,b,c,e},z).second);}
    req(in.eof()&&out.size()==66);return out;
}
void run(){auto ds=duals();uint64_t used=0;
    for(s=1;s<=5;s++){d=s+1;U full=(1u<<(2*d))-1,half=(1u<<d)-1;
        int pidx=0;uint64_t total=0,single=0,pair=0,dual=0;
        vector<int> h(full+1),f(full+1);vector<U> sub;
        auto ps=reps(s);req(ps.size()==array<int,5>{1,1,2,7,23}[s-1]);
        for(auto p:ps){prep(p);
            for(U P=1;P<=half;P++)for(U Q=1;Q<=half;Q++){
                U R=Q<<d,M=P|R;++total;sub.clear();
                for(U u=M;;u=(u-1)&M){h[u]=-100;f[u]=-100;sub.push_back(u);if(!u)break;}
                bool solved=false;
                for(auto [u,e,c]:T){U v=u&M;int z=c;
                    if((v&P)==P){if(!(e&P))continue;--z;}
                    if((v&R)==R){if(!(e&R))continue;--z;}
                    h[v]=max(h[v],z);
                    // w(P)=w(R)=a, all positive weights >=1, a>=s+1.
                    if(((v&P)==P&&z+pc(v&R)>=s)||((v&R)==R&&z+pc(v&P)>=s)||(v==M&&z+s+1>=s)){solved=true;break;}}
                if(solved){single++;continue;}
                // For masks u,v with union M, w(u)+w(v)>=2a+|u cap v|.
                // Failure would imply h(u)+w(u)<=s+a-1 for each template.
                for(U u:sub)f[u]=h[u]+pc(u);
                for(U b=M;b;b&=b-1){U x=b&-b;for(U u:sub)if(!(u&x))f[u]=max(f[u],f[u|x]);}
                for(U u:sub)if(h[u]+pc(u)+f[M^u]-pc(M)>=2*s-1){solved=true;break;}
                if(solved){pair++;continue;}
                auto it=ds.find({s,pidx,int(P),int(Q)});req(it!=ds.end());auto z=it->second;
                // Put w_i=1+x_i, x_i>=0. For every template u,
                // (1_u-1_P).x <= s-1-h[u]-|u|+|P|; equality
                // (1_P-1_R).x=|R|-|P|. Check the dual using integers.
                int rhs=z.mu*(pc(R)-pc(P));array<int,12> coeff{};
                for(U b=M;b;b&=b-1){int i=bit(b);coeff[i]=z.mu*((P>>i&1)?1:-1);}
                for(auto [u,l]:z.terms){req((u&M)==u&&h[u]>-100&&l>=0);
                    rhs+=l*(s-1-h[u]-pc(u)+pc(P));
                    for(U b=M;b;b&=b-1){int i=bit(b);coeff[i]+=l*(int(u>>i&1)-int(P>>i&1));}}
                for(U b=M;b;b&=b-1){int i=bit(b);req(coeff[i]>=z.scale*z.type*int(P>>i&1));}
                if(z.type)req(rhs+z.scale*pc(P)<z.scale*(s+1));else req(rhs<0);
                ds.erase(it);++dual;++used;
            }++pidx;
        }
        req(total==array<uint64_t,5>{9,49,450,6727,91287}[s-1]);
        req(dual==array<uint64_t,5>{0,0,0,8,58}[s-1]);
        cout<<"s="<<s<<" patterns="<<total<<" single="<<single<<" pair="<<pair<<" dual="<<dual<<'\n';
    }req(ds.empty()&&used==66);
}
} // namespace weighted

namespace boundary {
// At even boundaries t=4,6,8,10, s=t/2, a mixed t-path need not exist. Search
// a long simple path whose consecutive t-windows meet P and Q in >s vertices
// (not necessarily the same window).  The two windows are joined by slides.
int t,s,N;U ALL,PM;
int Q[10],ord[15];U g[15],A,B,C;uint64_t cases=0,fallback=0,nodes=0;
bool mixed(int v,U vis,int depth){++nodes;if((vis&A)==A||(vis&B)==B)return false;if(depth==t)return true;
    for(U u=g[v]&~vis;u;u&=u-1){int w=bit(u);if(mixed(w,vis|1u<<w,depth+1))return true;}return false;}
bool windows(int v,U vis,int depth,U win,bool red,bool blue){++nodes;ord[depth-1]=v;win|=1u<<v;
    if(depth>t)win^=1u<<ord[depth-t-1];if(depth>=t){red|=pc(win&B)<t-s;blue|=pc(win&A)<t-s;if(red&&blue)return true;}
    for(U u=g[v]&~vis;u;u&=u-1){int w=bit(u);if(windows(w,vis|1u<<w,depth+1,win,red,blue))return true;}return false;}
void check(){++cases;fill(g,g+N,0);C=0;
    for(int i=1;i<t;i++){g[i-1]|=1u<<i;g[i]|=1u<<(i-1);}
    for(int i=0;i<t;i++){if(Q[i]<t)C|=1u<<Q[i];if(i){g[Q[i-1]]|=1u<<Q[i];g[Q[i]]|=1u<<Q[i-1];}}
    A=PM^C;B=ALL^PM;
    for(U u=C;u;u&=u-1){int v=bit(u);if(mixed(v,1u<<v,1))return;}
    for(U u=A|B;u;u&=u-1){int v=bit(u);if(mixed(v,1u<<v,1))return;}
    ++fallback;for(U u=ALL;u;u&=u-1){int v=bit(u);if(windows(v,1u<<v,1,0,false,false))return;}req(false);
}
U rev(U m){U r=0;for(int i=0;i<t;i++)if(m>>i&1)r|=1u<<(t-1-i);return r;}
void run(int length){t=length;s=t/2;N=2*t-s;ALL=(1u<<N)-1;PM=(1u<<t)-1;cases=fallback=nodes=0;
    vector<U> p;for(U m=1;m<=PM;m++)if(pc(m)==s&&m<=rev(m))p.push_back(m);req(p.size()==array<int,4>{4,10,38,126}[s-2]);
    // Reversing either path and interchanging the paths preserves the test.
    for(size_t i=0;i<p.size();i++)for(size_t j=i;j<p.size();j++){
        vector<int>a;for(U u=p[i];u;u&=u-1)a.push_back(bit(u));
        do{int x=0,y=t;for(int k=0;k<t;k++)Q[k]=(p[j]>>k&1)?a[x++]:y++;check();}while(next_permutation(a.begin(),a.end()));}
    req(cases==array<uint64_t,4>{20,330,17784,960120}[s-2]);
    cout<<"t="<<t<<" s="<<s<<" patterns="<<cases<<" fallback="<<fallback<<" DFS nodes="<<nodes<<'\n';
}
} // namespace boundary
int main(){weighted::run();for(int t:{4,6,8,10})boundary::run(t);cout<<"PASS\n";}
