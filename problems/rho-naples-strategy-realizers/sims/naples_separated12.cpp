// Literal exhaustive census + independent greedy band criterion, zero-based internally.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Vec=vector<int>;
using Clause=vector<pair<int,int>>; // one-based indices, positive thresholds
using Target=vector<Clause>;
static uint64_t nodes=0,words=0,alltargets=0,witnesscalls=0;
static bool park(const Vec&a,const Vec&r){
    ++witnesscalls;Mask H=(1u<<a.size())-1;
    for(size_t i=0;i<a.size();++i){int x=a[i]-1;Mask low=H&((1u<<(x+1))-1)&~((1u<<max(0,x-r[i]))-1);if(low){H^=1u<<(31-__builtin_clz(low));continue;}Mask high=H&~((1u<<(x+1))-1);if(!high)return false;H^=high&-high;}
    return true;
}
static bool below(const Vec&a,const Vec&b){for(size_t i=0;i<a.size();++i)if(a[i]>b[i])return false;return true;}
static void traces(const Vec&a,Vec&r,Mask H,int i,vector<Vec>&mins){
    ++nodes;
    if(!H){for(const auto&m:mins)if(below(m,r))return;mins.erase(remove_if(mins.begin(),mins.end(),[&](const auto&m){return below(r,m);}),mins.end());mins.push_back(r);return;}
    int x=a[i]-1;
    if(H>>x&1){r[i]=0;traces(a,r,H^(1u<<x),i+1,mins);return;}
    Mask high=H&~((1u<<(x+1))-1),low=H&((1u<<x)-1);
    if(high){r[i]=0;traces(a,r,H^(high&-high),i+1,mins);}
    if(low){int p=31-__builtin_clz(low);if(x-p<=i){r[i]=x-p;traces(a,r,H^(1u<<p),i+1,mins);}}
}
static bool detect(const vector<Vec>&mins,Target&g){
    g.clear();assert(!mins.empty());int n=mins[0].size(),q=-1;Vec t(n);vector<Mask>supports;Mask all=0;
    for(auto&m:mins){Mask s=0;for(int i=1;i<n;++i)if(m[i]){if(t[i]&&t[i]!=m[i])return false;t[i]=m[i];s|=1u<<i;}int c=__builtin_popcount(s);if(q<0)q=c;else if(q!=c)return false;supports.push_back(s);all|=s;}
    Mask todo=all;int last=-1;size_t prod=1;
    while(todo){int x=__builtin_ctz(todo);Mask grp=1u<<x;for(int y=x+1;y<n;++y)if(todo>>y&1){bool co=false;for(Mask s:supports)if((s>>x&1)&&(s>>y&1)){co=true;break;}if(!co)grp|=1u<<y;}
        todo&=~grp;Clause cl;while(grp){int j=__builtin_ctz(grp);if(j<=last)return false;last=j;cl.emplace_back(j+1,t[j]);grp&=grp-1;}prod*=cl.size();g.push_back(move(cl));}
    if(g.size()!=size_t(q)||prod!=mins.size())return false;
    for(Mask s:supports)for(auto&c:g){int z=0;for(auto[i,t0]:c)z+=s>>(i-1)&1;if(z!=1)return false;}
    return true;
}
static bool nextword(Vec&a,int n){for(int i=int(a.size())-1;i>=0;--i){if(++a[i]<=n)return true;a[i]=1;}return false;}
static bool construct(int n,const Target&G,Vec&a){
    vector<bool>marked(n+1);for(auto&g:G)for(auto[i,t]:g)marked[i]=true;
    Vec U;for(int i=1;i<=n;++i)if(!marked[i])U.push_back(i);
    int S=0,d=0,up=0;a.assign(n,0);
    for(const Clause&g:G){int m=g.size();if(d>m-1)return false;Vec t;for(auto[i,t0]:g)t.push_back(t0);Vec v;
        int s;if(m==1)s=max(1,t[0]+1-S);else{Vec w=t;for(int j=m-2;j>=0;--j)w[j]=min(w[j],w[j+1]);int x=0;for(int j=0;j<m-1;++j){x=max({x+1,t[j]+1,w[j+1]});if(S+x>g[j].first)return false;v.push_back(x);}s=max(v.back()+1,t.back()+1);}
        int next=S+s;if(next>g[m-1-d].first+d||next>n)return false;int h=n+1-next;
        for(auto[i,t0]:g)a[i-1]=h+t0;
        vector<bool>reserved(s);for(int x:v)reserved[x]=true;
        for(int x=1;x<s;++x)if(!reserved[x]){assert(up<int(U.size()));a[U[up++]-1]=h+x;}
        // Cardinality of a maximum threshold matching, independent from backward-only greedy.
        sort(t.begin(),t.end());Vec slots{0};slots.insert(slots.end(),v.begin(),v.begin()+(m-1-d));int c=0;for(int x:t)if(c<int(slots.size())&&slots[c]<=x)++c;d=m-c;S=next;
    }
    for(int x=1;x<n+1-S;++x){assert(up<int(U.size()));a[U[up++]-1]=x;}
    assert(up==int(U.size()));for(int x:a)assert(1<=x&&x<=n);return true;
}
static void check_positive(const Target&g,const Vec&a,Vec&r,int b){if(b==int(g.size())){assert(park(a,r));return;}for(auto[i,t]:g[b]){r[i-1]=t;check_positive(g,a,r,b+1);r[i-1]=0;}}
static void check_witness(const Target&g,const Vec&a,bool full){int n=a.size();Vec r(n);check_positive(g,a,r,0);for(auto&cl:g){for(int i=0;i<n;++i)r[i]=i;for(auto[i,t]:cl)r[i-1]=t-1;assert(!park(a,r));}
    if(full){fill(r.begin(),r.end(),0);do{bool want=true;for(auto&cl:g){bool ok=false;for(auto[i,t]:cl)ok|=r[i-1]>=t;want&=ok;}assert(park(a,r)==want);int i=n-1;while(i>=0&&++r[i]>i){r[i]=0;--i;}if(i<0)break;}while(true);}}
static void enumerate(int n,int i,Target&g,set<Target>&pred,bool full){
    if(i>n){++alltargets;Vec a;if(construct(n,g,a)){check_witness(g,a,full);pred.insert(g);}return;}
    enumerate(n,i+1,g,pred,full);
    for(int t=1;t<i;++t){if(!g.empty()){g.back().emplace_back(i,t);enumerate(n,i+1,g,pred,full);g.back().pop_back();}g.push_back({{i,t}});enumerate(n,i+1,g,pred,full);g.pop_back();}
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):7;int minn=argc>2?atoi(argv[2]):1;assert(1<=minn&&minn<=maxn&&maxn<=10);
    for(int n=minn;n<=maxn;++n){nodes=words=alltargets=witnesscalls=0;set<Target>A,P;Vec a(n,1),r(n);Target g;vector<Vec>mins;
        do{++words;mins.clear();traces(a,r,(1u<<n)-1,0,mins);if(detect(mins,g))A.insert(g);}while(nextword(a,n));
        enumerate(n,2,g=Target{},P,n<=6);if(A!=P){for(auto&x:A)if(!P.count(x)){cerr<<"Missing real target: ";for(auto&cl:x){cerr<<"[";for(auto[i,t]:cl)cerr<<i<<":"<<t<<",";cerr<<"]";}cerr<<"\n";break;}for(auto&x:P)if(!A.count(x)){cerr<<"Extra predicted target\n";break;}return 1;}
        cout<<"n="<<n<<" words="<<words<<" trace_nodes="<<nodes<<" targets="<<alltargets<<" realized="<<P.size()<<" witness_calls="<<witnesscalls<<" PASS"<<endl;
    }
}
