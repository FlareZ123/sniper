#include <array>
#include <set>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=13, FULL=(1<<N)-1;
using Adj=array<int,N>;using Prof=array<int,4>;
const vector<Prof> profiles={{4,4,3,2},{4,3,3,3},{5,3,3,2},{4,3,4,2},{4,4,4,1},{5,2,3,3},{5,3,4,1},{5,2,4,2}};
int pc(int x){return __builtin_popcount((unsigned)x);}int low(int x){return __builtin_ctz((unsigned)x);}
vector<int> subsets[1<<N][6];
void add(Adj &A,int l,int r){for(int s=l;s;s&=s-1)A[low(s)]|=r;for(int s=r;s;s&=s-1)A[low(s)]|=l;}
int overlap(const Adj &A,int l,int r){int n=0;for(int s=l;s;s&=s-1)n+=pc(A[low(s)]&r);return n;}
bool allowed(Adj A){
 for(int x=0;x<N;x++){if(pc(A[x])>5)return false;for(int s=A[x];s;s&=s-1)if(A[x]&A[low(s)])return false;}
 for(int x=0;x<N;x++){
  int reachable=1<<x;
  for(int d=1;d<=9;d++){
   int nxt=0;for(int s=reachable;s;s&=s-1)nxt|=A[low(s)];reachable=nxt;
   if((d&1)&&(reachable&(1<<x)))return false;
  }
 }
 return true;
}
int M[4][4];Prof p,q,t,remaining;long long matrix_count,near_count,thirds,passes;Adj first{};int L[4];int cap;
int edges(Prof v){return v[0]*v[1]+v[2]*v[3];}
void examine(){
 matrix_count++;
 int R[4]={};for(int i=0;i<4;i++){int pool=L[i];for(int j=0;j<4;j++)for(int k=0;k<M[i][j];k++){assert(pool);int bit=pool&-pool;pool-=bit;R[j]|=bit;}assert(!pool);}
 int o=overlap(first,R[0],R[1])+overlap(first,R[2],R[3]);if(o>cap)return;near_count++;
 Adj U=first;add(U,R[0],R[1]);add(U,R[2],R[3]);
 for(int a:subsets[FULL][t[0]]){
  int rest=FULL^a,bad=0;for(int s=a;s;s&=s-1)bad|=U[low(s)];bad&=rest;int good=rest^bad;
  for(int z=0;z<=min(cap-o,t[1]);z++)for(int bv:subsets[bad][z])for(int b0:subsets[good][t[1]-z]){
   int b=bv|b0,ob=overlap(U,a,b);if(ob>cap-o)continue;
   if(t[0]==t[1] && a>b)continue;
   int rem=rest^b;
   for(int c:subsets[rem][t[2]]){
    int d=rem^c;
    if(t[2]==t[3] && c>d)continue;
    if(overlap(U,c,d)>cap-o-ob)continue;
    thirds++;
    Adj V=U;add(V,a,b);add(V,c,d);for(int x=0;x<N;x++)V[x]=FULL^(V[x]|(1<<x));
    if(allowed(V)){passes++;if(passes==1){cout<<"EXAMPLE second ";for(int s:R)cout<<s<<",";cout<<" third "<<a<<","<<b<<","<<c<<","<<d<<"\n";}}
   }
  }
 }
}
void row(int i,int j,int total){if(i==4){examine();return;}if(j==4){if(total==0)row(i+1,0,i+1<4?p[i+1]:0);return;}for(int x=0;x<=min(total,remaining[j]);x++){M[i][j]=x;remaining[j]-=x;row(i,j+1,total-x);remaining[j]+=x;}}
int main(){
 set<Prof> expected;
 for(int a=0;a<=5;a++)for(int b=0;b<=a;b++)for(int c=0;c<=5;c++)for(int d=0;d<=c;d++)
  if(a+b+c+d==13&&a+b>c+d&&a+b<=8&&c+d<=8&&a*b+c*d>=18)expected.insert({a,b,c,d});
 assert(expected==set<Prof>(profiles.begin(),profiles.end()));
 long long total_matrices=0,total_near=0,total_thirds=0,total_profiles=0;
 for(int m=0;m<=FULL;m++)for(int s=m;;s=(s-1)&m){if(pc(s)<=5)subsets[m][pc(s)].push_back(s);if(!s)break;}
for(int i=0;i<(int)profiles.size();i++)for(int j=i;j<(int)profiles.size();j++)for(int k=j;k<(int)profiles.size();k++){
 p=profiles[i];q=profiles[j];t=profiles[k];cap=edges(p)+edges(q)+edges(t)-62;if(cap<0)continue;remaining=q;first={};int offset=0;for(int u=0;u<4;u++){L[u]=((1<<p[u])-1)<<offset;offset+=p[u];}assert(offset==N);add(first,L[0],L[1]);add(first,L[2],L[3]);matrix_count=near_count=thirds=passes=0;row(0,0,p[0]);cout<<i<<j<<k<<" edges "<<cap+62<<" matrices "<<matrix_count<<" near "<<near_count<<" third "<<thirds<<" pass "<<passes<<endl;
 assert(passes==0);total_profiles++;total_matrices+=matrix_count;total_near+=near_count;total_thirds+=thirds;
 }
 assert(total_profiles==32&&total_matrices==64843&&total_near==3390&&total_thirds==45771);
 cout<<"PASS "<<total_profiles<<" "<<total_matrices<<" "<<total_near<<" "<<total_thirds<<"\n";
}
