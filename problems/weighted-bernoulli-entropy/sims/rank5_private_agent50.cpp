// Exact private-column and unsigned nonaxis-support census for rank five.
// The rank-four entropy-loss penalty is bounded by 14; lower ranks by their rank.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <cassert>
using namespace std;using I=long long;using A=array<int,5>;
I C[64][64]{};int pc[32],pw3[6]={1,3,9,27,81,243};int b[5]={0,1,2,3,14};
int N=27;A a{},cap{};int P=0,L=0;vector<int>masks;int mult[32]{};I tuple_count=0,tuples_fail=0,profiles=0,fail=0,maxbound=0;ofstream out;
I best(const int*h){I v[32]{},ans=1LL<<60;int s=pc[P];for(int J=P;J;J=(J-1)&P)v[J]=I(pw3[5-s])*(1LL<<(pc[J]-1))*C[N][max(2,h[J])];for(int Q=P;Q;Q=(Q-1)&P){I z=1000000LL*b[5-pc[Q]];for(int J=P;J;J=(J-1)&P)if(J&Q)z+=v[J];ans=min(ans,z);}return ans;}
void profile(){profiles++;int h[32];fill(h,h+32,1000);for(int K=1;K<32;K++){int J=K&P;if(!J)continue;int z=0;for(int i=0;i<5;i++)if(J>>i&1)z+=a[i];for(int M:masks)if(mult[M]){int k=M&K;if(pc[k]==1||((k&~P)==0&&(pc[k]&1)))z+=mult[M];}h[J]=min(h[J],z);}I z=best(h);maxbound=max(maxbound,z);if(z>1000000LL*N){fail++;out<<N;for(int x:a)out<<' '<<x;for(int M:masks)out<<' '<<mult[M];out<<' '<<z<<'\n';}}
// Enumerate multisets of nonaxis support masks with total L and row capacities.
void rec(int i,int rem,int extra){if(!rem){profile();return;}if(i==(int)masks.size()||extra<0)return;int sum=0;for(int x:cap)sum+=x;if(sum<2*rem)return;int M=masks[i],w=pc[M],mx=rem;if(w>2)mx=min(mx,extra/(w-2));for(int j=0;j<5;j++)if(M>>j&1)mx=min(mx,cap[j]);for(int c=0;c<=mx;c++){mult[M]=c;for(int j=0;j<5;j++)if(M>>j&1)cap[j]-=c;rec(i+1,rem-c,extra-c*(w-2));for(int j=0;j<5;j++)if(M>>j&1)cap[j]+=c;}mult[M]=0;}
void check_tuple(){int sum=0;P=0;for(int i=0;i<5;i++){sum+=a[i];if(a[i])P|=1<<i;}if(sum<2*N-40||sum>=N)return;tuple_count++;int h[32]{};for(int J=P;J;J=(J-1)&P)for(int i=0;i<5;i++)if(J>>i&1)h[J]+=a[i];if(best(h)<=1000000LL*N)return;tuples_fail++;for(int i=0;i<5;i++)cap[i]=8-a[i];L=N-sum;I prev=profiles,prevf=fail;rec(0,L,sum-(2*N-40));cerr<<"tuple";for(int x:a)cerr<<' '<<x;cerr<<" profiles "<<profiles-prev<<" fail "<<fail-prevf<<endl;}
void tuples(int i,int lo){if(i==5){check_tuple();return;}for(int x=lo;x<=7;x++){a[i]=x;tuples(i+1,x);}}
int main(int argc,char**argv){assert(argc==3);N=atoi(argv[1]);assert(N>=23&&N<=36);out.open(argv[2]);assert(out);for(int i=0;i<32;i++)pc[i]=__builtin_popcount((unsigned)i);for(int i=1;i<32;i++)if(pc[i]>=2)masks.push_back(i);sort(masks.begin(),masks.end(),[](int a,int b){if(pc[a]!=pc[b])return pc[a]>pc[b];return a<b;});ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c);for(int h=2;h<=N;h++)assert(C[N][h]);tuples(0,0);cout<<"N "<<N<<" tuples "<<tuple_count<<" tuple residual "<<tuples_fail<<" profiles "<<profiles<<" failures "<<fail<<" maxbound "<<maxbound<<endl;}
