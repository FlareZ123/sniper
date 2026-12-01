// Exact census of sparse monotone two-chain boards beyond existing generator bounds.
// g++ -O3 -march=native -fopenmp -std=c++17 width2-sparse-mixed-agent1.cpp -o census
// args: Nmax areaMax maxG Nmin minG areaMin
// OMP_NUM_THREADS=4 ./census 42 64 4 2 4 0
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint64_t;using I=__int128_t;
const int MX=44,GM=8;
U choose_[MX][MX],den[MX];I wt[MX][MX];
string str(I x){if(!x)return "0";bool s=x<0;if(s)x=-x;string a;while(x){a+=char('0'+x%10);x/=10;}if(s)a+='-';reverse(a.begin(),a.end());return a;}
struct Shape{array<uint8_t,MX/2+1> h{};uint16_t area=0;uint8_t a=0,b=0;}; // h bottom-to-top (decreasing); zero-padded
struct Counts{U pairs=0,invalid=0,additive=0,evaluated=0,negative=0;};
void gen(vector<Shape>*out,Shape &s,int m,int maxh,int cap,int g,int maxG){
 if(g)out[g].push_back(s);
 if(g==maxG||s.a==m)return;
 int used=s.a,area=s.area,oldb=s.b;
 for(int x=1;x<=maxh;x++)for(int l=1;l<=m-used&&area+x*l<=cap;l++){
  fill(s.h.begin()+used,s.h.begin()+used+l,x);s.a=used+l;s.area=area+x*l;s.b=max(oldb,x);
  gen(out,s,m,x-1,cap,g+1,maxG);
  fill(s.h.begin()+used,s.h.begin()+used+l,0);s.a=used;s.area=area;s.b=oldb;
 }
}
I score(int m,int n,const Shape &lower,const Shape &upper){
 alignas(64) U z[MX/2+1][MX]{};for(int j=0;j<=n;j++)z[0][j]=1;
 for(int i=1;i<=m;i++){
  int lo=lower.h[m-i]+1,hi=n-upper.h[i-1];if(lo>hi)continue;
  for(int s=min(i,n);s>=1;s--){
   U v=0;auto *a=z[s-1],*b=z[s];int j0=max(lo,s);
   for(int j=j0;j<=hi;j++){v+=a[j-1];b[j]+=v;}
   for(int j=max(j0,hi+1);j<=n;j++)b[j]+=v;
  }
 }
 I ans=0;for(int s=0;s<=min(m,n);s++)ans+=I(z[s][n])*wt[m+n][s];return ans;
}
int main(int argc,char**argv){
 int maxN=argc>1?atoi(argv[1]):42,cap=argc>2?atoi(argv[2]):64,maxG=argc>3?atoi(argv[3]):4,minN=argc>4?atoi(argv[4]):2,minG=argc>5?atoi(argv[5]):4,minArea=argc>6?atoi(argv[6]):0;
 if(maxN>42||minN<2||maxG>GM||maxG<4||cap<1)return 2;
 for(int i=0;i<MX;i++){choose_[i][0]=choose_[i][i]=1;for(int j=1;j<i;j++)choose_[i][j]=choose_[i-1][j-1]+choose_[i-1][j];}
 for(int d=2;d<=maxN;d++){U l=1;for(int s=0;s<=d/2;s++)l=l/std::gcd(l,choose_[d-1][s])*choose_[d-1][s];den[d]=l;for(int s=0;s<=d/2;s++)wt[d][s]=I(l/choose_[d-1][s])*(s%2?-1:1);}
 vector<pair<int,int>>tasks;for(int N=minN;N<=maxN;N++)for(int m=1;m<=N/2;m++)tasks.emplace_back(m,N-m);
 // Sort larger tasks first for balanced parallel work; all outputs deterministic modulo order.
 reverse(tasks.begin(),tasks.end());Counts totals[GM+1][GM+1]{};double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t ti=0;ti<tasks.size();ti++){
  auto[m,n]=tasks[ti];vector<Shape>sh[GM+1];Shape empty;sh[0].push_back(empty);gen(sh,empty,m,n,cap,0,maxG);
  for(int g=1;g<=maxG;g++)sort(sh[g].begin(),sh[g].end(),[](const Shape&a,const Shape&b){return tie(a.area,a.h)<tie(b.area,b.h);});
  Counts c[GM+1][GM+1]{};
  for(int g=minG;g<=maxG;g++)for(int a=0;a<=g/2;a++){
   int b=g-a;if(a==0&&g<=4)continue; // existing one-direction theorem
   auto &x=sh[a],&y=sh[b];auto &ct=c[a][b];
   for(size_t i=0;i<x.size();i++){
    const Shape &upper=x[i];size_t j0=(a==b?i:0); // dual symmetry, same generator counts
    // both sorted by area; enumerate every pair exactly once in selected orientation
    for(size_t j=j0;j<y.size();j++){
     const Shape &lower=y[j];if(upper.area+lower.area>cap)break;if(upper.area+lower.area<minArea)continue;ct.pairs++;
     // No increasing rook can meet both supports if separated in rows AND columns.
     if(a>0&&b<=4&&upper.a+lower.a<=m&&upper.b+lower.b<=n){ct.additive++;continue;}
     bool ok=true;
     if(upper.a+lower.a>m){for(int row=m-lower.a;row<upper.a;row++)if(int(lower.h[m-1-row])+int(upper.h[row])>n){ok=false;break;}}
     if(!ok){ct.invalid++;continue;}
     I v=score(m,n,lower,upper);ct.evaluated++;
     if(v<0){ct.negative++;
      #pragma omp critical
      {cout<<"NEG N="<<m+n<<" m="<<m<<" n="<<n<<" g="<<a+b<<" lower="<<b<<" upper="<<a<<" score="<<str(v)<<" den="<<den[m+n]<<" L=";for(int row=0;row<m;row++)cout<<int(lower.h[m-1-row])<<',';cout<<" R=";for(int row=0;row<m;row++)cout<<int(upper.h[row])<<',';cout<<'\n'<<flush;}
     }
    }
   }
  }
  #pragma omp critical
  {
   for(int g=minG;g<=maxG;g++)for(int a=0;a<=g/2;a++){int b=g-a;if(a==0&&g<=4)continue;auto &u=c[a][b],&t=totals[a][b];t.pairs+=u.pairs;t.invalid+=u.invalid;t.additive+=u.additive;t.evaluated+=u.evaluated;t.negative+=u.negative;assert(u.pairs==u.invalid+u.additive+u.evaluated);
    cout<<"N="<<m+n<<" m="<<m<<" n="<<n<<" lower="<<b<<" upper="<<a<<" pairs="<<u.pairs<<" invalid="<<u.invalid<<" additive="<<u.additive<<" evaluated="<<u.evaluated<<" negative="<<u.negative<<'\n';}
   cout<<flush;
   if(ti%20==0)cerr<<"task "<<ti<<"/"<<tasks.size()<<" N="<<m+n<<" elapsed="<<omp_get_wtime()-start<<'\n'<<flush;
  }
 }
 for(int g=minG;g<=maxG;g++)for(int a=0;a<=g/2;a++){int b=g-a;if(a==0&&g<=4)continue;auto &u=totals[a][b];cout<<"TOTAL lower="<<b<<" upper="<<a<<" pairs="<<u.pairs<<" invalid="<<u.invalid<<" additive="<<u.additive<<" evaluated="<<u.evaluated<<" negative="<<u.negative<<'\n';}
 cerr<<"elapsed="<<omp_get_wtime()-start<<'\n';
}
