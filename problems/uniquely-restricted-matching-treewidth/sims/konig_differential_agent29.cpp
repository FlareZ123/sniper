// Literal induced-perfect-matching oracle for the 13-vertex gadget reduction.
// C++17: g++ -O3 -std=c++17 konig_differential_agent29.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
const vector<pair<int,int>> H={{1,7},{0,7},{2,8},{0,8},{3,9},{0,9},{4,10},{3,10},{5,11},{2,11},{6,12},{3,12},{8,11},{9,10}};
const vector<vector<int>> P={{0,1,2,5},{3,6},{0,2,5},{4,6},{4,6},{0,1}};
struct Clause {int source;array<int,5> vars;};
bool sat(int n,vector<Clause> const& C){for(int bits=0;bits<(1<<n);bits++){bool ok=1;for(auto const& c:C){int b=0;for(int i=0;i<5;i++)b|=(((bits>>c.vars[i])&1)==c.source)<<i;ok&=(b==2||b==15||b==18||b==30||b==31);}if(ok)return 1;}return 0;}
struct G {vector<U>a;int mu;unordered_map<U,uint8_t> memo;G(int n,vector<Clause> const&C):a(11*n+2+13*C.size()),mu(5*n+2+6*C.size()){
 auto edge=[&](int i,int j){a[i]|=U(1)<<j;a[j]|=U(1)<<i;};edge(0,1);int v=n+2;for(int i=0;i<n;i++)for(int s=0;s<2;s++){int x=v++,y=v++,z=v++,p=v++,q=v++;edge(x,p);edge(p,y);edge(y,q);edge(q,z);edge(i+2,x);edge(s,y);edge(s,z);}for(auto const& c:C){for(auto [i,j]:H)edge(v+i,v+j);for(int i=0;i<6;i++)for(int j:P[i])edge(i==0?1-c.source:c.vars[i-1]+2,v+j);v+=13;}assert(v==(int)a.size());memo[0]=1;}
 int pm(U S){auto it=memo.find(S);if(it!=memo.end())return it->second;int i=-1,d=INT_MAX;U Q=S;while(Q){int j=__builtin_ctzll(Q);Q&=Q-1;int k=__builtin_popcountll(S&a[j]);if(k<d){i=j;d=k;if(d<=1)break;}}int r=0;U T=S^(U(1)<<i),B=T&a[i];while(B){U b=B&-B;B^=b;r+=pm(T^b);if(r>=2){r=2;break;}}memo.emplace(S,r);return r;}
 bool check(int d){int N=a.size(),omit=N-2*(mu-d);U F=(U(1)<<N)-1;function<bool(int,int,U)> rec=[&](int i,int k,U S){if(!k)return pm(S)==1;for(int j=i;j<=N-k;j++)if(rec(j+1,k-1,S^(U(1)<<j)))return true;return false;};return rec(0,omit,F);}
};
int main(){int tested=0,yes=0;for(int bits=0;bits<32;bits++)for(int s=0;s<2;s++){Clause c{s,{}};for(int i=0;i<5;i++)c.vars[i]=(bits>>i)&1;vector<Clause>C={c};G g(2,C);bool exp=sat(2,C);assert(!g.check(0));assert(g.check(1)==exp);tested++;yes+=exp;}vector<Clause>C={{1,{0,0,0,0,0}},{0,{0,0,0,0,0}}};G g(2,C);assert(!sat(2,C));assert(!g.check(0));assert(!g.check(1));tested++;mt19937 gen(291210);int twoYes=0,twoNo=0;for(int rep=0;rep<16;rep++){vector<Clause> C(2);for(int i=0;i<2;i++){C[i].source=i;for(int&v:C[i].vars)v=gen()%2;}G g(2,C);bool exp=sat(2,C);assert(!g.check(0));assert(g.check(1)==exp);tested++;yes+=exp;twoYes+=exp;twoNo+=!exp;}cout<<"opposite-sign pair tests: "<<twoYes<<" satisfiable, "<<twoNo<<" unsatisfiable\n";cout<<"literal differential PASS "<<tested<<" instances, "<<yes<<" satisfiable\n";}
