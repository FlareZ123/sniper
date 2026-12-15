// Exact scalar-affine support and four-time list-recovery censuses over F17.
// Build: g++ -std=c++17 -O3 -march=native -fopenmp repeat12.cpp -o repeat12
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
constexpr int p=17;
int pop(U m){return __builtin_popcount(m);}
int shift(int m,int b){return ((m<<b)|(m>>(p-b)))&((1<<p)-1);}
int scale(int m,int a){int r=0;for(int x=0;x<p;x++)if(m>>x&1)r|=1<<(a*x%p);return r;}
vector<int> elem(int m){vector<int>a;for(int i=0;i<p;i++)if(m>>i&1)a.push_back(i);return a;}
pair<vector<vector<int>>,vector<vector<int>>> reps(){
 vector<vector<int>> aff,tr;
 for(int m=0;m<(1<<p);m++)if(pop(m)==5){
  bool t=true;for(int b=1;b<p;b++)if(shift(m,b)<m){t=false;break;}if(!t)continue;
  tr.push_back(elem(m));bool f=true;
  for(int a=2;a<p&&f;a++)for(int b=0;b<p;b++)if(shift(scale(m,a),b)<m){f=false;break;}
  if(f)aff.push_back(elem(m));
 }
 assert(aff.size()==25&&tr.size()==364);return {aff,tr};
}
void four_time(const vector<vector<int>>&aff,const vector<vector<int>>&tr){
 // Normalize times 0,infinity,1,s. A affine representative, B translation representative.
 for(int s=2;s<p;s++){
  long long grids=0,cases=0,witnesses=0;
  for(auto A:aff)for(auto B:tr){
   U C[17]{},D[17]{};int bit=0;
   for(int a:A)for(int b:B){C[(a+b)%p]|=1u<<bit;D[(a+s*b)%p]|=1u<<bit;bit++;}
   vector<U> c;for(U m:C)if(m)c.push_back(m);
   sort(c.begin(),c.end(),[](U a,U b){return pop(a)>pop(b);});
   int n=c.size(),k=min(5,n),ub=0;for(int j=0;j<k;j++)ub+=pop(c[j]);if(ub<14)continue;
   grids++;
   auto dfs=[&](auto&&self,int at,int left,U m)->void{
    if(!left){
     cases++;int hist[6]{};for(U d:D)hist[pop(m&d)]++;
     int remain=5,cap=0;for(int i=5;i>=1;i--){int take=min(remain,hist[i]);cap+=i*take;remain-=take;}
     witnesses+=cap>=14;return;
    }
    if(n-at<left)return;
    int ub=pop(m);for(int j=0;j<left;j++)ub+=pop(c[at+j]);if(ub<14)return;
    self(self,at+1,left-1,m|c[at]);self(self,at+1,left,m);
   };dfs(dfs,0,k,0);
  }
  cout<<"four-time s="<<s<<" grids="<<grids<<" cases="<<cases<<" witnesses="<<witnesses<<'\n';
  assert(grids==943&&cases==10517&&witnesses==0);
 }
}
void repeat_scan(const vector<vector<int>>&aff){
 vector<U> masks;for(U m=0;m<(1u<<25);m++)if(pop(m)>=15)masks.push_back(m);
 vector<pair<int,int>> grids;for(int i=0;i<(int)aff.size();i++)for(int j=i;j<(int)aff.size();j++)grids.emplace_back(i,j);
 assert(masks.size()==7119516&&grids.size()==325);
 long long stage1=0,stage2=0,stage3=0,stage4=0,profiles[14]{};
 #pragma omp parallel for reduction(+:stage1,stage2,stage3,stage4,profiles[:14]) schedule(dynamic)
 for(int g=0;g<(int)grids.size();g++){
  auto A=aff[grids[g].first],B=aff[grids[g].second];
  // Chunk union lookup: 25 cells, 16 nonanchor projective evaluation directions.
  alignas(64) U v[4][256][16]{};U proj[16][17]{};
  for(int i=0;i<25;i++){
   int a=A[i/5],b=B[i%5];
   for(int t=0;t<16;t++){int y=(a+(t+1)*b)%17;v[i/8][1<<(i%8)][t]=1u<<y;proj[t][y]|=1u<<i;}
  }
  for(int j=0;j<4;j++)for(int m=1;m<256;m++)if(m&(m-1))
   for(int t=0;t<16;t++)v[j][m][t]=v[j][m&-m][t]|v[j][m&(m-1)][t];
  U col[5]{};for(int i=0;i<25;i++)col[i%5]|=1u<<i;
  for(U m:masks){
   int K=pop(m),emin=max(0,85-5*K);
   alignas(64) int cs[16];int n5=0,n15=0,n16=0,n17=0;
   for(int t=0;t<16;t++){
    int c=pop(v[0][m&255][t]|v[1][m>>8&255][t]|v[2][m>>16&255][t]|v[3][m>>24][t]);
    cs[t]=c;n5+=c==5;n15+=c>=15;n16+=c>=16;n17+=c>=17;
   }
   if((emin>4||n17+n5<emin+2)&&(emin>9||n16+n5<max(emin,5)+2)&&n15+n5<max(emin,10)+2)continue;
   stage1++;
   int r0=0,r1=0;for(int i=0;i<5;i++){r0+=min(17,5*pop((m>>(5*i))&31));r1+=min(17,5*pop(m&col[i]));}
   emin=max(emin,85-min(r0,r1));if(emin>13)continue;stage2++;
   for(int e=emin;e<=13;e++){
    int T=85-e,D=13-e;
    if((e<5?n17:(e<10?n16:n15))+n5<e+2)continue;
    int sum=0,mx=0;
    for(int t=0;t<16;t++){
     int c=cs[t],d=c<=4?100:c==5?0:min(c-5,(T+c-1)/c-5);
     d=max(0,d);sum+=d;mx=max(mx,d);
    }
    if(sum-mx>D)continue;stage3++;profiles[e]++;
    int dv[16],dn[16],cnt[16][6]{};
    for(int t=0;t<16;t++){
     dv[t]=cs[t]>=5?cs[t]-5:100;
     for(int y=0;y<17;y++)cnt[t][pop(m&proj[t][y])]++;
     dn[t]=100;
     for(int d=0;d<=D;d++){
      int cap=0;for(int j=1;j<=5;j++)cap+=cnt[t][j]*min(5*j,5+d);
      if(cap>=T){dn[t]=d;break;}
     }
    }
    for(int omit=0;omit<16;omit++){
     int ncost=0;vector<int> delta,dvals;bool bad=false;
     for(int t=0;t<16;t++)if(t!=omit){
      if(cs[t]<5){bad=true;break;}
      ncost+=dn[t];delta.push_back(dv[t]-dn[t]);dvals.push_back(dv[t]);
     }
     if(bad)continue;sort(delta.begin(),delta.end());sort(dvals.begin(),dvals.end());
     int minsum=ncost,Dvlow=0;
     for(int l=0;l<=15;l++){
      if(l>0){minsum+=delta[l-1];Dvlow+=dvals[l-1];}
      if(minsum>D||Dvlow>D||12*(l+2)-D>125)continue;
      int mv=min(125,12*(l+2)-Dvlow),tcap=0;
      for(int j=1;j<=5;j++){
       int wmax=0;for(int w=1;w<=5*j;w++)if(w<=j*min(5,(13+mv+w)/17))wmax=w;
       tcap+=cnt[omit][j]*wmax;
      }
      if(tcap<T)continue;
      stage4++;
      #pragma omp critical
      cout<<"survivor grid="<<g<<" mask="<<m<<" e="<<e<<" omit="<<omit+1<<" l="<<l<<'\n';
     }
    }
   }
  }
 }
 cout<<"supports="<<grids.size()*masks.size()<<" stages "<<stage1<<' '<<stage2<<' '<<stage3<<' '<<stage4<<" profiles";
 for(auto x:profiles)cout<<' '<<x;cout<<'\n';
 assert(stage1==79065&&stage2==76711&&stage3==2086&&stage4==0);
 const long long expect[14]={59,97,39,22,1,260,89,219,211,59,860,118,32,20};
 for(int e=0;e<=13;e++)assert(profiles[e]==expect[e]);
}
int main(){auto [aff,tr]=reps();four_time(aff,tr);repeat_scan(aff);cout<<"PASS: four-time bound and repeated-high support exclusion\n";}
