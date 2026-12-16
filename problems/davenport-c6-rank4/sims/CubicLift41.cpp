#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using T=array<int,12>;using R=array<int,10>;
const int inv[5]={0,1,3,2,4};
int md(int a){a%=5;return a<0?a+5:a;}
vector<int>C;const T bases[3]={{1,0,0,1,5,6,6,5,21,5,20,21},{1,0,0,1,5,6,6,5,6,5,5,21},{1,0,0,1,5,6,21,5,6,5,20,21}};
R row(int pt){int s=pt%5,y=pt/5+1;return{1,s,y,md(s*s),md(s*y),md(y*y),md(s*s*s),md(s*s*y),md(s*y*y),md(y*y*y)};}
int matrixrank(uint32_t m){R piv[10]{};int r=0;while(m){int p=__builtin_ctz(m);m&=m-1;R a=row(p);for(int j=0;j<10;j++)if(a[j]){if(piv[j][j]){int k=a[j];for(int i=j;i<10;i++)a[i]=md(a[i]-k*piv[j][i]);}else{int k=inv[a[j]];for(int i=j;i<10;i++)piv[j][i]=md(a[i]*k);r++;break;}}if(r==10)return r;}return r;}
int8_t ranks[1<<20];
int getrank(uint32_t m){if(ranks[m]<0)ranks[m]=matrixrank(m);return ranks[m];}
bool quick(uint32_t m){int a[4];for(int i=0;i<4;i++)a[i]=__builtin_popcount(m>>(5*i)&31);sort(a,a+4);return a[0]>=2&&a[1]>=3&&a[2]>=4&&a[3]>=5;}
struct Word{int mask,y;};
int main(int argc,char**argv){for(int m=0;m<4096;m++){int b=0;for(int i=0;i<12;i++)if(m>>i&1)b^=i+4;if(!b)C.push_back(m);}assert(C.size()==256);fill(ranks,ranks+(1<<20),-1);int start=argc>1?stoi(argv[1]):0,stop=argc>2?stoi(argv[2]):3;for(int f=start;f<stop;f++){
 T t=bases[f];vector<Word> words;for(int c:C){int x=0,y=0;for(int i=0;i<12;i++){int sign=(c>>i&1)?-1:1;x+=sign*(t[i]%5);y+=sign*(t[i]/5);}if(md(3*x)==1){y=md(3*y);assert(y);words.push_back({c,y});}}assert(words.size()==120);
 // Sort high-population y slices first so the early rank certificate often stops quickly.
 int count[5]={};for(auto w:words)count[w.y]++;stable_sort(words.begin(),words.end(),[&](Word a,Word b){return count[a.y]>count[b.y];});
 vector<int> free;int fixed=1;while(t[fixed]/5==0)fixed++;for(int i=1;i<12;i++)if(i!=fixed)free.push_back(i);assert(free.size()==10);
 static uint8_t A[3125][120],B[3125][120];for(int n=0;n<3125;n++){int d[5],v=n;for(int i=0;i<5;i++){d[i]=v%5;v/=5;}for(int j=0;j<120;j++){int a=0,b=0,c=words[j].mask;for(int i=0;i<5;i++){a+=((c>>free[i]&1)?-1:1)*d[i];b+=((c>>free[i+5]&1)?-1:1)*d[i];}A[n][j]=md(3*a);B[n][j]=md(3*b);}}
 uint64_t bad=0,allzero=0,unique=0,early=0;map<pair<int,int>,uint64_t> hist;for(int a=0;a<3125;a++)for(int b=0;b<3125;b++){if(!a&&!b)continue;uint32_t m=0,rep=0;bool full=false;for(int j=0;j<120;j++){int s=A[a][j]+B[b][j];if(s>=5)s-=5;uint32_t bit=1u<<(s+5*(words[j].y-1));rep|=m&bit;m|=bit;if((j==79||j==99)&&quick(m)){full=true;break;}}
 if(full||quick(m)){early++;continue;}int r=getrank(m);if(r<10){bad++;allzero++;hist[{r,0}]++;cout<<f<<' '<<a<<' '<<b<<' '<<m<<' '<<rep<<' '<<r<<'\n';continue;}
 uint32_t single=m&~rep;bool ok=false;while(single){int p=__builtin_ctz(single);single&=single-1;if(getrank(m^(1u<<p))<10){ok=true;break;}}if(ok){bad++;unique++;hist[{r,1}]++;cout<<f<<' '<<a<<' '<<b<<' '<<m<<' '<<rep<<' '<<r<<'\n';}
 }
 cerr<<"base "<<f<<" fixed "<<fixed<<" early "<<early<<" bad "<<bad<<" zero "<<allzero<<" unique "<<unique<<" hist ";for(auto [k,v]:hist)cerr<<k.first<<','<<k.second<<':'<<v<<' ';cerr<<'\n';
 }}
