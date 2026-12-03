// Exact continuous interval certificate for normalized weighted triangles with k pendant leaves.
// g++ -std=c++17 -O3 separated_triangle_cert_agent35.cpp -o cert && ./cert
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using I=__int128_t;
constexpr int D=4096;
struct Box {array<int,6> l,h;};
// x_01,x_12,x_20,a_0,a_1,a_2. b_i=a_i+(1-a_i)*(1-a_i-s_i).
int edge[3][2]={{0,2},{0,1},{1,2}};
I min_b(int l,int h,int s){ // denominator 4D^2, min a+(1-a)max(0,1-a-s/D)
 int L=2*l,H=2*h, v=max(L,min(H,D-s));
 I y=max(0,2*D-v-2*s);
 return I(2*D)*v+I(2*D-v)*y;
}
I lower(const Box& b){
 I B[3];int R[3];
 for(int i=0;i<3;i++){B[i]=min_b(b.l[3+i],b.h[3+i],b.h[edge[i][0]]+b.h[edge[i][1]]);R[i]=D-b.h[3+i];}
 I L=B[0]*B[1]*B[2];
 int e_u[3]={0,1,2},e_v[3]={1,2,0};
 for(int e=0;e<3;e++){int u=e_u[e],v=e_v[e],w=3-u-v;L+=I(b.l[e])*(I(D)*D-I(b.h[3+u])*b.h[3+v])*B[w]*16*D;}
 for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;L+=I(b.l[edge[i][0]])*b.l[edge[i][1]]*R[j]*R[k]*64*I(D)*D;}
 return L;
}
int certify(int k,int num,int den){ Box init;init.l.fill(0);init.h.fill(D);for(int i=k;i<3;i++)init.h[3+i]=0;
 I scale=64;for(int i=0;i<6;i++)scale*=D; vector<Box> st{init};uint64_t nodes=0,passed=0,infeasible=0;
 while(!st.empty()){
  Box b=st.back();st.pop_back();nodes++;
  bool feas=true;
  for(int i=0;i<3;i++){int e=edge[i][0],f=edge[i][1],a=3+i;int sum=b.l[e]+b.l[f]+b.l[a];if(sum>D){feas=false;break;}for(int j:{e,f,a})b.h[j]=min(b.h[j],D-sum+b.l[j]);}
  if(!feas){infeasible++;continue;}
  if(lower(b)*den>=scale*num){passed++;continue;}
  int j=-1,w=0;for(int i=0;i<6;i++)if(b.h[i]-b.l[i]>w){w=b.h[i]-b.l[i];j=i;}
  if(j<0){cerr<<"FAIL singleton:";for(int x:b.l)cerr<<' '<<x;cerr<<"\n";return 1;}
  int mid=(b.h[j]+b.l[j])/2;Box c=b;b.h[j]=mid;
  // Closed intervals [lo,mid], [mid,hi], ensuring no gaps in the real domain.
  if(w<=1){cerr<<"FAIL resolution:";for(int x:b.l)cerr<<' '<<x;cerr<<"\n";return 2;}
  c.l[j]=mid;st.push_back(c);st.push_back(b);
 }
 cerr<<"PASS k="<<k<<" lower="<<num<<"/"<<den<<" nodes="<<nodes<<" passed="<<passed<<" infeasible="<<infeasible<<"\n";
 return 0;
}
int main(){return certify(1,11,20)||certify(2,1,2)||certify(3,2,5);}
