#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Vec = array<int,11>;
using Word = vector<int>;
const array<int,11> states = {0,1,2,4,8,16,5,10,20,9,18};
// independent mark subsets of C5: empty, five singletons, five diagonals
int root(int x, array<int,10>& p) { while(p[x]!=x) x=p[x]; return x; }
bool forest(const Word& a, const Word& b) {
    array<int,10> p; iota(p.begin(),p.end(),0);
    for(size_t i=0;i<a.size();++i){int u=root(a[i],p),v=root(b[i]+5,p);if(u==v)return false;p[u]=v;}
    return true;
}
void words(int m,int lo,Word& cur,vector<Word>& out){
    if((int)cur.size()==m){out.push_back(cur);return;}
    for(int i=lo;i<5;++i){cur.push_back(i);words(m,i,cur,out);cur.pop_back();}
}
int pop(int x){return __builtin_popcount((unsigned)x);}
int best(const Vec& v){int a=-100;for(int i=0;i<11;++i)a=max(a,2*pop(states[i])+v[i]);return a;}
Vec add_vec(const Vec& a,const Vec& b){Vec c;for(int i=0;i<11;++i)c[i]=a[i]+b[i];return c;}
int main(){
    array<set<Vec>,4> low; uint64_t total=0;
    for(int m=1;m<=9;++m){
        Word cur;vector<Word> W;words(m,0,cur,W);uint64_t count=0;
        int minimum=100;array<int,4> countlow{};
        for(const auto& a:W)for(const auto& b0:W)for(int r=0;r<m;++r){
            Word b=b0;rotate(b.begin(),b.begin()+r,b.end());if(!forest(a,b))continue;++count;
            // Maximal conflict edges within one bundle: consecutive arcs with disjoint blockers.
            int edges=0;for(int i=0;i<m;++i){int j=(i+1)%m;if(a[i]!=a[j]&&b[i]!=b[j])edges|=1<<i;}
            // Exact independence numbers for all allowed witness masks via subset DP.
            vector<int> adj(m),alpha(1<<m);
            for(int i=0;i<m;++i)if(edges>>i&1){int j=(i+1)%m;adj[i]|=1<<j;adj[j]|=1<<i;}
            for(int mask=1;mask<(1<<m);++mask){int i=__builtin_ctz((unsigned)mask);int rest=mask^(1<<i);alpha[mask]=max(alpha[rest],1+alpha[rest&~adj[i]]);}
            array<int,11> am{},bm{};
            for(int j=0;j<11;++j)for(int i=0;i<m;++i){if(!(states[j]>>a[i]&1))am[j]|=1<<i;if(!(states[j]>>b[i]&1))bm[j]|=1<<i;}
            Vec v;for(int i=0;i<11;++i){int f=0;for(int j=0;j<11;++j)f=max(f,pop(states[j])+alpha[am[i]&bm[j]]);v[i]=2*f-(m+3);}
            minimum=min(minimum,v[0]);
            if(v[0]<0 || (v[0]==0&&*min_element(v.begin(),v.end())<0)){cerr<<"LOCAL FAIL\n";return 1;}
            if(v[0]<4){++countlow[v[0]];low[v[0]].insert(v);}
        }
        total+=count;cout<<"m="<<m<<" profiles="<<count<<" min_empty="<<minimum<<" low_counts=";for(int c:countlow)cout<<c<<",";cout<<"\n";
    }
    cout<<"total profiles="<<total<<" distinct low vectors=";for(auto& x:low)cout<<x.size()<<",";cout<<"\n";
    // Empty total >=4 is automatic; zero-cost profiles never hurt.
    // With empty total <=3 there are only 1, 2 or 3 positive profiles.
    for(int c=1;c<=3;++c)for(const auto& v:low[c])if(best(v)<4){cerr<<"SINGLE FAIL\n";return 1;}
    uint64_t pairs11=0,pairs12=0,triples=0;set<Vec> sums11;
    for(const auto& v:low[1])for(const auto& w:low[1]){++pairs11;Vec z=add_vec(v,w);if(best(z)<4){cerr<<"PAIR11 FAIL\n";return 1;}sums11.insert(z);}
    for(const auto& v:low[1])for(const auto& w:low[2]){++pairs12;if(best(add_vec(v,w))<4){cerr<<"PAIR12 FAIL\n";return 1;}}
    for(const auto& v:sums11)for(const auto& w:low[1]){++triples;if(best(add_vec(v,w))<4){cerr<<"TRIPLE FAIL\n";return 1;}}
    cout<<"pair11="<<pairs11<<" distinct sums="<<sums11.size()<<" pair12="<<pairs12<<" triple tests="<<triples<<" PASS\n";
}
