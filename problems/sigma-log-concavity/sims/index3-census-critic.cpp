#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;using W=__uint128_t;
struct Pat {int r; vector<int> factor3,factor4;};
vector<Pat> pats; vector<int> col; int m,n; U cases=0,connected=0,fail=0,best3=0,best4=0;vector<int> best;
void partitions(vector<int>&a,int r){if((int)a.size()==m){Pat p;p.r=r;p.factor3.resize(1<<m);p.factor4.resize(1<<m);for(int s=1;s<(1<<m);s++){int z=0;for(int i=0;i<m;i++)if(s>>i&1)z|=1<<a[i];int k=__builtin_popcount((unsigned)z);p.factor3[s]=max(0,3-k);p.factor4[s]=4-k;}pats.push_back(move(p));return;}for(int i=0;i<=min(r,3);i++){a.push_back(i);partitions(a,max(r,i+1));a.pop_back();}}
int falling(int q,int r){int x=1;for(int i=0;i<r;i++)x*=q-i;return x;}
void eval(){cases++;int seen=1,old=0;while(seen!=old){old=seen;for(int s:col)if(s&seen)seen|=s;}if(seen!=(1<<m)-1)return;connected++;U p3=0,p4=0;for(auto&p:pats){U x=p.r<=3?falling(3,p.r):0,y=falling(4,p.r);for(int s:col){x*=p.factor3[s];y*=p.factor4[s];}p3+=x;p4+=y;}assert(p3%6==0&&p4%12==0);U f3=p3/6,f4=p4/12;assert(f3&&f4);if(W(f3)*f3<f4){fail++;if(fail==1){cerr<<"FAIL ";for(int s:col)cerr<<s<<",";cerr<<" F3="<<f3<<" F4="<<f4<<"\n";}}if(!best3||W(f3)*f3*best4<W(best3)*best3*f4){best3=f3;best4=f4;best=col;}}
void rec(int low){if((int)col.size()==n){eval();return;}for(int s=low;s<(1<<m);s++){col.push_back(s);rec(s);col.pop_back();}}
int main(){for(m=1;m<=5;m++){pats.clear();vector<int>a;partitions(a,0);for(n=m;n<=11-m;n++){cases=connected=fail=best3=best4=0;best.clear();rec(1);cout<<m<<"x"<<n<<" cases="<<cases<<" conn="<<connected<<" fail="<<fail<<" min="<<best3<<"^2/"<<best4<<" masks=";for(int s:best)cout<<s<<",";cout<<endl;}}}
