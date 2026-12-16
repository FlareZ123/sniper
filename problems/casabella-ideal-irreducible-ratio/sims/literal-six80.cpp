#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std; using U=__uint128_t;
int m=6,F; U all,Smask;
vector<array<int,6>> profiles; vector<U> ideals;
array<int,6> u{},a{};
bool in(U b,int i){return i>=0 && i<=F && ((b>>i)&1);}
U product(U x,U y){U z=0;while(x){int i;uint64_t lo=(uint64_t)x;if(lo)i=__builtin_ctzll(lo);else i=64+__builtin_ctzll((uint64_t)(x>>64));z|=(y<<i)&all;x^=(U(1)<<i);}return z;}
void enumerate(int r){if(r==m){for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(a[(i+j)%m]>a[i]+u[j]+(i+j)/m)return;U z=0;for(int x=0;x<=F;x++)if(x/m>=a[x%m])z|=U(1)<<x;profiles.push_back(a);ideals.push_back(z);return;}for(a[r]=0;a[r]<=u[r];++a[r])enumerate(r+1);}
void test(int q,vector<int> t,int M){
 int h=6/q; assert(t.size()==(size_t)h);auto T=[&](int n){return n/h>=t[n%h];};int c=0;for(int r=0;r<h;r++)c=max(c,h*t[r]+r-h+1);int L=q*(c+1);
 auto S=[&](int n){return n>=q*M || (n%q==0 && T(n/q));};
 F=q*M-1;assert(F<127);all=(U(1)<<(F+1))-1;Smask=0;for(int x=0;x<=F;x++)if(S(x))Smask|=U(1)<<x;
 for(int r=0;r<6;r++){int x=r;while(!S(x))x+=6;u[r]=x/6;}a.fill(0);profiles.clear();ideals.clear();enumerate(1);int N=ideals.size();map<U,int> lookup;for(int i=0;i<N;i++)lookup[ideals[i]]=i;vector<bool> red(N,false);int R=0;
 for(int i=0;i<N;i++)for(int j=i;j<N;j++){U z=product(ideals[i],ideals[j]);if(z!=ideals[i]&&z!=ideals[j]){auto it=lookup.find(z);assert(it!=lookup.end());red[it->second]=true;}}
 int gen=0,genR=0,center=0;for(int i=0;i<N;i++){bool ir=!red[i]&&ideals[i]!=Smask;R+=ir;vector<int>A(q,100000), MM(q,100000);for(int r=0;r<6;r++){A[r%q]=min(A[r%q],6*profiles[i][r]+r);MM[r%q]=min(MM[r%q],6*u[r]+r);}bool good=true;for(int j=1;j<q;j++){good&=A[j]>=L&&MM[j]-A[j]>=L;for(int k=1;k<q;k++){int r=(j+k)%q;if(r)good&=A[k]+MM[j]-A[r]>=L;}}
 if(q==3)good&=abs(2*A[1]-A[2])>=L&&abs(2*A[2]-A[1])>=L;
 if(!good)continue;gen++;genR+=ir;auto principal=[&](int j){for(int k=0;k<c;k++)if(in(ideals[i],A[j]+q*k)!=T(k))return false;return true;};bool want;if(q==2)want=principal(1);else{bool central=2*A[1]>A[2]&&2*A[2]>A[1];center+=central;bool lowNontriv=false;for(int k=0;k<c;k++)if(in(ideals[i],q*k)&&!T(k))lowNontriv=true;want=central&&lowNontriv&&principal(1)&&principal(2);}if(ir!=want){cerr<<"MISMATCH q "<<q<<" M "<<M<<" profile ";for(int v:profiles[i])cerr<<v<<' ';cerr<<"\n";exit(1);}}
 cout<<"q="<<q<<" T=";for(int x:t)cout<<x<<",";cout<<" M="<<M<<" N="<<N<<" R="<<R<<" generic="<<gen<<" genR="<<genR<<" central="<<center<<" PASS\n";
}
int main(){for(int M:{12,18,24,30})test(3,{0,1},M);for(int M:{18,25})test(3,{0,2},M);for(auto t:vector<vector<int>>{{0,1,1},{0,1,2},{0,2,1},{0,2,2},{0,3,1}})for(int M:{15,25})test(2,t,M);}
