// Exhaust all Hamming-distance 1, 2, and 3 edge toggles around the
// recorded 9x15 near-miss, retaining graphs with every degree >=2.
#include <bits/stdc++.h>
using namespace std;
static long long C[16][16];
static int pc[512];
static const int BASE[15]={127,123,92,127,439,447,87,507,103,102,253,242,287,127,127};
long long score(const int A[15]) {
  long long p[16]={},q[16]={};
  for(int S=0;S<512;S++) {
    int u=0; for(int j=0;j<15;j++) if(A[j]&S) ++u;
    int s=pc[S]; for(int k=s;k<=15;k++) p[k]+=C[15-u][k-s];
  }
  for(int k=0;k<16;k++) q[k]=p[k]-(k>=2?3*q[k-2]:0)-(k>=4?q[k-4]:0);
  long long z=0; for(int k=12;k<16;k++) z+=llabs(q[k]); return z;
}
bool admissible(const int A[15]) {
  int rd[9]={},cd[15]={};
  for(int j=0;j<15;j++) for(int i=0;i<9;i++) if(A[j]>>i&1) ++rd[i],++cd[j];
  return *min_element(rd,rd+9)>=2 && *min_element(cd,cd+15)>=2;
}
int main(){
  for(int n=0;n<16;n++){C[n][0]=1;for(int k=1;k<=n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}
  for(int S=0;S<512;S++)pc[S]=__builtin_popcount((unsigned)S);
  int A[15];copy(BASE,BASE+15,A);long long base=score(A);long long best[4]={base,base,base,base};
  long long checked[4]={0,0,0,0};
  for(int k=1;k<=3;k++) {
    vector<int> pick(k);
    function<void(int,int)> rec=[&](int pos,int start){
      if(pos==k){int B[15];copy(A,A+15,B);for(int e:pick)B[e/9]^=1<<(e%9);if(!admissible(B))return;++checked[k];best[k]=min(best[k],score(B));return;}
      for(int e=start;e<135;e++){pick[pos]=e;rec(pos+1,e+1);}
    };
    rec(0,0);
  }
  cout<<"base="<<base<<"\n";
  for(int k=1;k<=3;k++)cout<<k<<"-flip admissible="<<checked[k]<<" minimum score="<<best[k]<<"\n";
  if(best[1]<base||best[2]<base||best[3]<base)return 1;
  cout<<"PASS: no admissible graph within Hamming radius 3 improves the quotient-tail L1 score.\n";
}
