#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using P=vector<int>;
using Rows=map<int,set<P>>;
int rank_of(const P& a){int p=-1;array<int,5> b{};int r=0;for(int i=0;i<(int)a.size();i++)if(a[i]){if(p<0)p=i;int t=i^p;for(int j=4;j>=0;j--)if((t>>j)&1){if(b[j])t^=b[j];else{b[j]=t;r++;break;}}}return r;}
void fw(P &a){int n=a.size();for(int h=1;h<n;h*=2)for(int i=0;i<n;i+=2*h)for(int j=i;j<i+h;j++){int x=a[j],y=a[j+h];a[j]=x+y;a[j+h]=x-y;}}
Rows profiles(int r){int d=1<<r;Rows result;P a(d);a[0]=16;long long total=0;auto walk=[&](auto&&self,int i,int k)->void{if(i==d){if((256+64*k)%d)return;int f2=(256+64*k)/d;if(f2<32||f2%8)return;P f=a;fw(f);for(int&v:f){if(v<0||v%d)return;v/=d;}if(rank_of(f)!=r)return;total++;sort(f.rbegin(),f.rend());while(!f.empty()&&f.back()==0)f.pop_back();result[f2].insert(f);return;}for(int v:{-8,0,8}){a[i]=v;self(self,i+1,k+(v!=0));}};walk(walk,1,0);cout<<"rank "<<r<<" arrays "<<total<<"\n";return result;}
P repeat(int x,int n){return P(n,x);}
P make(P p,int v,int n){p.insert(p.end(),n,v);return p;}
int energy(const P&a){int v=0;for(int x:a)v+=x*x;return v;}
int cost(int b){return b==2?3:b>=3?15*((b-1)*(b-1)/4):0;}
void parts(int n,int m,P &a,map<int,int>&mins){if(!n){if(a.size()>16)return;int f=4*(energy(a)-32),c=0;for(int b:a)c+=cost(b);if(!mins.count(f)||c<mins[f])mins[f]=c;return;}for(int x=m;x<=n;x++){a.push_back(x);parts(n-x,x,a,mins);a.pop_back();}}
set<int> lifts(P p,int peak,const Rows& dst){auto at=find(p.begin(),p.end(),peak);assert(at!=p.end());swap(p[0],*at);set<int> ans;P v;auto rec=[&](auto&&self,int i)->void{if(i==(int)p.size()){P q=v;sort(q.rbegin(),q.rend());int f=energy(q);auto it=dst.find(f);if(it!=dst.end()&&it->second.count(q))ans.insert(f);return;}for(int a=(i==0);a<=p[i]/2;a++){int size=v.size();if(a)v.push_back(a);if(p[i]-a)v.push_back(p[i]-a);self(self,i+1);v.resize(size);}};rec(rec,0);return ans;}
int main(){map<int,Rows> R;for(int r=2;r<=4;r++){R[r]=profiles(r);for(auto &[f,ps]:R[r]){cout<<"energy "<<f<<": ";for(auto&p:ps){for(int x:p)cout<<x<<",";cout<<"; ";}cout<<"\n";}}
assert((R[2]==Rows{{64,{{4,4,4,4}}},{80,{{6,6,2,2}}},{96,{{8,4,4}}},{112,{{10,2,2,2}}}}));
assert((R[3]==Rows{{32,{repeat(2,8)}},{40,{make(repeat(3,4),1,4)}},{48,{make({4,4},2,4)}},{56,{make({5,5},1,6)}},{64,{{4,4,4,4},{6,4,2,2,2}}},{80,{{8,2,2,2,2}}},{88,{make({9},1,7)}}}));
assert((R[4]==Rows{{32,{repeat(2,8),make({3,3,2,2},1,6)}},{40,{make({4},2,6),make({4,4},1,8)}},{48,{make({4,4},2,4),make({5,4},1,7)}},{56,{make({6},2,5)}},{72,{make({8},1,8)}}}));
R[5]={{32,{repeat(2,8)}},{40,{make({4},2,6),make({4,4},1,8)}}}; // analytic rank-five lemma in manuscript
map<int,int> mins;P tmp;parts(24,1,tmp,mins);set<vector<int>> survivors;
for(int r=2;r<=4;r++)for(auto &[f,ps]:R[r]){if(f<56)continue;for(auto&p:ps){set<int> peaks(p.begin(),p.end());for(int c:peaks)if(c>=3){auto l=lifts(p,c,R[r+1]);if(l.empty())continue;int u=15*(*l.rbegin()/8-4);cout<<"row "<<r<<" peak "<<c<<" f "<<f<<" lifted";for(int v:l)cout<<" "<<v;cout<<" lower "<<mins.at(f)<<" upper "<<u<<"\n";if(mins.at(f)<=u)survivors.insert({r,f,c});}}}
assert((survivors==set<vector<int>>{{2,80,6},{2,96,4},{2,96,8},{2,112,10},{3,64,4},{3,88,9}}));
assert((lifts({6,4,2,2,2},4,R[4])==set<int>{32,40,56}));
cout<<"PASS: profile and scalar necessary-condition tables\n";
}
