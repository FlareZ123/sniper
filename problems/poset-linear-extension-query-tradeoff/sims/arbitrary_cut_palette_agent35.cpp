#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;using I=__uint128_t;
const int NC=128,NE=45;
vector<int> em,ew;vector<U> cov;U w4;
int pc(U x){return __builtin_popcountll(x);}int bit(U x){return __builtin_ctzll(x);}int wt(U x){return 3*pc(x)+pc(x&w4);}
int bit128(I x){return U(x)?bit(U(x)):64+bit(U(x>>64));}
U choose[129][9];vector<array<int,128>> action;
void init(){for(int s=0;s<256;++s){int a=pc(s&7),b=pc(s&248);int w=(a==0&&b==3)?4:(a==1&&b==2)||(a==3&&b==1)?3:0;if(w){if(w==4)w4|=1ULL<<em.size();em.push_back(s);ew.push_back(w);}}assert(em.size()==45);
 for(int s=0;s<128;++s){U m=0;for(int i=0;i<45;++i)if((em[i]&s)==0||(em[i]&s)==em[i])m|=1ULL<<i;assert(wt(m)>=19);cov.push_back(m);}
 for(int i=0;i<=128;++i){choose[i][0]=1;for(int j=1;j<=8&&j<=i;++j)choose[i][j]=(i==j?1:choose[i-1][j-1]+choose[i-1][j]);}
 array<int,3>A={0,1,2};do{array<int,5>B={3,4,5,6,7};do{array<int,8>p;copy(A.begin(),A.end(),p.begin());copy(B.begin(),B.end(),p.begin()+3);array<int,128>act;for(int i=0;i<128;++i){int s=0;for(int j=0;j<8;++j)if(i>>j&1)s|=1<<p[j];act[i]=min(s,255^s);}action.push_back(act);}while(next_permutation(B.begin(),B.end()));}while(next_permutation(A.begin(),A.end()));assert(action.size()==720);
}
struct Cover{vector<int> masks;array<int,8> mult{};};
vector<Cover> covers;
void gen(int k){int full=(1<<k)-1;vector<int>s;auto rec=[&](auto&& self,int start,int v)->void{if(v==full){for(int i=0;i<(int)s.size();++i){int x=0;for(int j=0;j<(int)s.size();++j)if(i!=j)x|=s[j];if(x==full)return;}Cover c;c.masks=s;for(int m:s)for(int j=0;j<k;++j)if(m>>j&1)++c.mult[j];covers.push_back(c);return;}if((int)s.size()==k)return;for(int m=start;m<=full;++m)if((m&~v)!=0){s.push_back(m);self(self,m+1,v|m);s.pop_back();}};rec(rec,1,0);}
int sigs[NE];
vector<int> count(I a,int k){vector<int>s(1<<k);int j=0;fill(sigs,sigs+NE,0);for(I x=a;x;x&=x-1,++j){U m=cov[bit128(x)];for(U z=m;z;z&=z-1)sigs[bit(z)]|=1<<j;}for(int i=0;i<NE;++i)s[sigs[i]]+=ew[i];return s;}
bool solve(vector<int>s,int k,int mode){int full=(1<<k)-1;array<int,8>d{};for(int m=1;m<=full;++m)for(int j=0;j<k;++j)if(m>>j&1)d[j]+=s[m];vector<int> used(covers.size());auto orig=s;for(int r=19;r;--r){int best=-1;long long bestscore=-(1LL<<60);for(int ci=0;ci<(int)covers.size();++ci){auto&c=covers[ci];bool ok=true;long long score=0;for(int m:c.masks){if(!s[m]){ok=false;break;} // prefer abundant signatures and fewer resources
  if(mode==0)score+=1000*s[m]-10000;
  if(mode==1)score+=1000*s[m]-15000;
  if(mode==2)score+=100000/(s[m]+1)-30000;
  if(mode==3)score+=1000*s[m]-5000;
  if(mode==4)score+=1000*s[m]-100000;
  if(mode==5)score+=1000*s[m]-10000-1000*pc(m);
 }if(!ok)continue;for(int j=0;j<k;++j){if(d[j]-c.mult[j]<r-1){ok=false;break;}score-=1000000LL*(c.mult[j]-1)/(d[j]-r+1);}if(!ok)continue;if(score>bestscore){bestscore=score;best=ci;}}
 if(best<0)return false;auto&c=covers[best];++used[best];for(int m:c.masks)--s[m];for(int j=0;j<k;++j)d[j]-=c.mult[j];}
 // positive validation against original supply and exact cover union
 vector<int> usedsig(1<<k);int bins=0;for(int i=0;i<(int)covers.size();++i)if(used[i]){int v=0;for(int m:covers[i].masks){v|=m;usedsig[m]+=used[i];}assert(v==full);bins+=used[i];}assert(bins==19);for(int m=1;m<=full;++m)assert(usedsig[m]<=orig[m]);return true;
}
U rankmask(I a){U r=0;int j=1;for(;a;a&=a-1)r+=choose[bit128(a)][j++];return r;}
void run(int k){covers.clear();gen(k);cout<<"covers "<<covers.size()<<endl;assert(k!=4||covers.size()==49);assert(k!=5||covers.size()==462);U total=choose[128][k],reps=0,bad=0,checked=0;vector<U>seen((total+63)/64);I a=(I(1)<<k)-1;while(a&&checked<total){if(!(seen[checked>>6]>>(checked&63)&1)){++reps;auto s=count(a,k);bool ok=false;for(int mode=0;mode<6&&!ok;++mode)ok=solve(s,k,mode);if(!ok){++bad;cerr<<"FAIL k="<<k<<" cuts=";for(I z=a;z;z&=z-1)cerr<<bit128(z)<<",";cerr<<" counts=";for(int j=1;j<(1<<k);++j)if(s[j])cerr<<j<<":"<<s[j]<<",";cerr<<"\n";}for(auto const&p:action){I t=0;for(I z=a;z;z&=z-1)t|=I(1)<<p[bit128(z)];U r=rankmask(t);seen[r>>6]|=1ULL<<(r&63);}}
  ++checked;I c=a&-a,r=a+c;a=(((r^a)>>2)/c)|r;
 }assert(checked==total);cout<<"k="<<k<<" subsets="<<total<<" reps="<<reps<<" bad="<<bad<<"\n"<<flush;}
int main(int argc,char**argv){init();run(argc>1?atoi(argv[1]):4);}
