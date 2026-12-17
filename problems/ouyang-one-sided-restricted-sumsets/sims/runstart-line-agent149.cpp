// Rank-one seven-start exclusion, n=16, w=9, partitions 24--28.
// C++17, exact integer arithmetic; assertions must remain enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int P=101;
int inv[P];
using A7=array<int,7>;
const A7 parts[5]={{1,2,2,2,2,3,4},{2,2,2,2,2,2,4},{1,1,2,3,3,3,3},{1,2,2,2,3,3,3},{2,2,2,2,2,3,3}};
vector<A7> perms[5];
struct Stats { long long assignments=0,large=0,duplicate=0,overweight=0,wide=0,small=0,remaining=0; };
Stats stats[5];
long long byrank[7]={}, models=0;
A7 s{};

// Rank of exact signed-difference equality matrix. Equal positive differences
// suffice for an increasing integer realization; F_101 rank is exact by the
// incidence expansion (every j-minor has absolute value <= 2^j <= 64).
int rankS(const A7& a) {
  int x[33],y[33]; fill(x,x+33,-1);
  int mat[6][6]={},r=0;
  for(int j=1;j<7;j++)for(int i=0;i<j;i++) {
    int d=a[j]-a[i];
    if(x[d]<0){x[d]=j;y[d]=i;continue;}
    int row[6]={}; if(j)row[j-1]++; if(i)row[i-1]--; if(x[d])row[x[d]-1]--;if(y[d])row[y[d]-1]++;
    for(int k=0;k<6;k++) {
      row[k]=(row[k]+P)%P;if(!row[k])continue;
      if(mat[k][k]) {
        int t=row[k];for(int l=k;l<6;l++)row[l]=(row[l]-t*mat[k][l]%P+P)%P;
      } else {
        int t=inv[row[k]];for(int l=k;l<6;l++)mat[k][l]=row[l]*t%P;r++;break;
      }
    }
    if(r==5)return r; // the nonzero integer model is already a kernel vector
  }
  return r;
}
void test(const A7& a,int id,int k,int h) {
  const int H=a[6],L=parts[id][6];
  if(k*H+abs(h)*(L-1)<129)return;
  int start[7];for(int i=0;i<7;i++)start[i]=k*a[i];
  for(const auto& l:perms[id]) {
    auto& z=stats[id];z.assignments++;
    int lo=1000,hi=-1000;
    for(int i=0;i<7;i++) {
      lo=min(lo,start[i]+min(0,h*(l[i]-1)));
      hi=max(hi,start[i]+max(0,h*(l[i]-1)));
    }
    const int span=hi-lo;
    if(span<129)continue;
    z.large++;assert(span<=256);
    array<int,16> b;int n=0;
    for(int i=0;i<7;i++)for(int t=0;t<l[i];t++)b[n++]=start[i]+h*t;
    assert(n==16);sort(b.begin(),b.end());
    if(adjacent_find(b.begin(),b.end())!=b.end()){z.duplicate++;continue;}
    uint64_t bits[5]={};int freq[257]={},cnt=0;
    bool fail=false;
    for(int j=1;j<16&&!fail;j++)for(int i=0;i<j;i++) {
      const int d=b[j]-b[i];assert(d>0&&d<=256);
      if(++freq[d]>9){z.overweight++;fail=true;break;}
      uint64_t mask=1ULL<<(d%64);
      if(!(bits[d/64]&mask)) {
        bits[d/64]|=mask;
        if(++cnt>40){z.wide++;fail=true;break;}
      }
    }
    if(fail)continue;
    if(cnt<=20){z.small++;continue;}
    z.remaining++;
    cerr<<"Unresolved integer model: partition="<<id+24<<" k="<<k<<" h="<<h<<" q="<<cnt<<" points=";
    for(int x:b){cerr<<x<<",";} cerr<<"\n";
  }
}
void go(int i,int next) {
  if(i==7) {
    int g=0;for(int x:s)g=gcd(g,x);if(g!=1)return;
    // Choose one of S and H-S. Both signs of h are tested below.
    for(int j=0;j<7;j++) {
      int a=s[j],b=s[6]-s[6-j];if(a>b)return;if(a<b)break;
    }
    uint64_t ds=0;
    for(int j=1;j<7;j++)for(int k=0;k<j;k++)ds|=1ULL<<(s[j]-s[k]);
    int q=__builtin_popcountll(ds);
    if(q>16)return; // 21-q equality rows cannot then have rank five
    int r=rankS(s);byrank[r]++;if(r!=5)return;
    models++;
    const int H=s[6],kmax=q>=10?2:4;
    if(q<=9)assert(H<=14); // exact finite bound, independently used for span <=256
    for(int id=0;id<5;id++)for(int k=1;k<=kmax;k++)for(int h=1;h<=2*H;h++)
      if(gcd(k,h)==1){test(s,id,k,h);test(s,id,k,-h);}
    return;
  }
  for(int x=next;x<=32-(6-i);x++){s[i]=x;go(i+1,x+1);}
}
int main() {
  for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1){inv[i]=j;break;}
  for(int id=0;id<5;id++) {
    auto l=parts[id];do{perms[id].push_back(l);}while(next_permutation(l.begin(),l.end()));
  }
  go(1,1);
  cout<<"models="<<models<<"\n";assert(models==3214);
  for(int r=0;r<7;r++)cout<<"rank "<<r<<" "<<byrank[r]<<"\n";
  const long long expect[5][2]={{13243020,8507160},{441434,282828},{1524180,1162965},{2032240,1343492},{304836,162825}};
  for(int id=0;id<5;id++) {
    auto z=stats[id];
    cout<<"partition="<<id+24<<" permutations="<<perms[id].size()<<" assignments="<<z.assignments<<" large="<<z.large<<" duplicate="<<z.duplicate<<" overweight="<<z.overweight<<" wide="<<z.wide<<" small="<<z.small<<" remaining="<<z.remaining<<"\n";
    assert(z.assignments==expect[id][0]&&z.large==expect[id][1]);
    assert(z.large==z.duplicate+z.overweight+z.wide+z.small+z.remaining);
    assert(z.remaining==0);
  }
}
