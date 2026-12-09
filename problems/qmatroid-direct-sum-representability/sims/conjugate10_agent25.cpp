// q=4, m=10: aligned-cut rejection of families with a nonfixed relative-Frobenius pair
#include <bits/stdc++.h>
using namespace std;
constexpr int N=1<<20, M=N-1;
vector<int> ex(2*M), lg(N,-1), cid(N,-1), rep, frob, sig, minid;
vector<array<int,5>> slopes;
vector<int> sub, ext, mins, fixedcls; int quad;
int F[4], w;
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[M-lg[a]];}
int sq(int a){return mul(a,a);}
int conj(int a){for(int i=0;i<10;i++)a=sq(a);return a;}
array<int,5> sl(int a){array<int,5> t;t[0]=a;for(int i=0;i<4;i++)t[i+1]=inv(a^F[i]);return t;}
void init(){
 int poly=0;for(int p=3;p<N;p+=2){int a=1,j=0;do{ex[j++]=a;a<<=1;if(a&N)a^=N|p;}while(a!=1&&a&&j<M);if(j==M&&a==1){poly=p;break;}}
 assert(poly);for(int i=0;i<M;i++){assert(lg[ex[i]]<0);lg[ex[i]]=i;ex[M+i]=ex[i];}
 F[0]=0;F[1]=1;F[2]=w=ex[M/3];F[3]=w^1;
 for(int x:F)cid[x]=-2;
 for(int a=2;a<N;a++)if(cid[a]==-1){int id=rep.size(), cnt=0;rep.push_back(a);auto ss=sl(a);for(int s:ss)for(int u=1;u<4;u++)for(int v:F){int z=mul(F[u],s)^v;assert(cid[z]==-1||cid[z]==id);if(cid[z]==-1)cnt++;cid[z]=id;}assert(cnt==60||cnt==12);}
 assert(rep.size()==17477);quad=-1;
 for(int i=0;i<(int)rep.size();i++){int a=rep[i];frob.push_back(cid[sq(a)]);sig.push_back(cid[conj(a)]);auto t=sl(a);for(int& s:t)s=lg[s];slopes.push_back(t);if(sq(sq(sq(sq(a))))==a){assert(quad<0);quad=i;}else if(conj(a)==a)sub.push_back(i);else ext.push_back(i);}
 assert(quad>=0&&sub.size()==17&&ext.size()==17459);
 for(int i=0;i<(int)rep.size();i++){int j=i,mi=i;for(int k=0;k<20;k++){j=frob[j];mi=min(mi,j);}assert(j==i);minid.push_back(mi);}
 for(int i:ext)if(sig[i]!=i&&minid[i]==i)mins.push_back(i); for(int i=0;i<(int)rep.size();i++)if(sig[i]==i)fixedcls.push_back(i); assert(fixedcls.size()==273);
 cerr<<"modulus "<<poly<<" quad "<<quad<<" internal "<<sub.size()<<" external "<<ext.size()<<" nonfixed orbit minima "<<mins.size()<<"\n";
}
struct Cut{
 int piv[20]={},freepos[20],d=0;int tab[4][32];vector<int> wl; uint32_t post[1<<14]={}; int tag=0;
 int reduce(int x){for(int i=19;i>=0;i--)if((x>>i&1)&&piv[i])x^=piv[i];int y=0;for(int i=0;i<d;i++)if(x>>freepos[i]&1)y|=1<<i;return y;}
 int proj(int x)const{return tab[0][x&31]^tab[1][x>>5&31]^tab[2][x>>10&31]^tab[3][x>>15];}
 Cut(int a,int b){for(int x:{1,w,a,mul(w,a),b,mul(w,b)}){for(int j=19;j>=0;j--)if(x>>j&1){if(piv[j])x^=piv[j];else{piv[j]=x;x=0;break;}}assert(x==0);}for(int i=0;i<20;i++)if(!piv[i])freepos[d++]=i;assert(d==14);for(int i=0;i<4;i++)for(int j=0;j<32;j++)tab[i][j]=reduce(j<<(5*i));
 // points of span(1,a,b): leading nonzero coefficient 1
 wl.push_back(lg[1]);for(int x:F)wl.push_back(lg[x^a]);for(int x:F)for(int y:F)wl.push_back(lg[x^mul(y,a)^b]);assert(wl.size()==21);for(int l:wl)assert(l>=0&&proj(ex[l])==0);
 }
 bool add(int i,uint32_t bit){for(int sl:slopes[i])for(int l:wl){int x=ex[sl+l];int y=proj(x);if(!y)return false;post[y]|=bit;post[proj(mul(w,x))]|=bit;post[proj(mul(w^1,x))]|=bit;}return true;}
 bool pairtest(int a,int b){ ++tag; for(int sl:slopes[a])for(int l:wl){int x=ex[sl+l];int y=proj(x);if(!y)return false;post[y]=tag;post[proj(mul(w,x))]=tag;post[proj(mul(w^1,x))]=tag;}for(int sl:slopes[b])for(int l:wl){int y=proj(ex[sl+l]);if(!y||post[y]==(uint32_t)tag)return false;}return true;}
 uint32_t test(int i,uint32_t live)const{for(int sl:slopes[i])for(int l:wl){int y=proj(ex[sl+l]);if(!y)return 0;live&=~post[y];if(!live)return 0;}return live;}
};
// independent literal witness check for residual tuple: all aligned pair/cut tests
bool survives(array<int,4> a){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){int k=-1,l=-1;for(int t=0;t<4;t++)if(t!=i&&t!=j){if(k<0)k=t;else l=t;}for(int x:slopes[a[i]])for(int y:slopes[a[j]]){Cut c(ex[x],ex[y]);if(!c.add(a[k],1)||!c.test(a[l],1))return false;}}return true;}
int main(int argc,char**argv){init();char mode=argc>1?argv[1][0]:'I';int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):mins.size();assert(lo>=0&&lo<=hi&&hi<=(int)mins.size());uint64_t initial=0,after1=0,afterpair=0,final=0,cutcount=0;auto start=chrono::steady_clock::now();
 for(int ix=lo;ix<hi;ix++){int b=mins[ix],c=sig[b];assert(b!=c);
 if(mode=='P'){
  vector<int> cand;for(int d:ext)if(d<sig[d]&&d!=b&&d!=c&&sig[d]!=b&&sig[d]!=c)cand.push_back(d);initial+=cand.size();int no=0;
  for(int x:slopes[b])for(int y:slopes[c]){if(cand.empty())break;Cut cut(ex[x],ex[y]);cutcount++;size_t pos=0;for(int d:cand)if(cut.pairtest(d,sig[d]))cand[pos++]=d;cand.resize(pos);if(no++==0)after1+=pos;}
  afterpair+=cand.size();for(int d:cand)if(survives({b,c,d,sig[d]})){cout<<"UNRESOLVED "<<b<<' '<<c<<' '<<d<<' '<<sig[d]<<endl;final++;}
 }else{
 assert(mode=='I'||mode=='F');const vector<int>& small=(mode=='I'?sub:fixedcls);vector<int> big=(mode=='I'?ext:fixedcls);if(mode=='I')big.push_back(quad);sort(big.begin(),big.end());
 for(int off=0;off<(int)small.size();off+=32){int len=min(32,(int)small.size()-off);uint32_t full=len==32?~0u:(1u<<len)-1;vector<pair<int,uint32_t>> cand;
 for(int d:big)if(d!=b&&d!=c){uint32_t mask=full;if(mode=='F'){mask=0;for(int k=0;k<len;k++)if(small[off+k]<d)mask|=1u<<k;}if(mask){cand.emplace_back(d,mask);initial+=__builtin_popcount(mask);}}int no=0;
 for(int x:slopes[b])for(int y:slopes[c]){if(cand.empty())break;Cut cut(ex[x],ex[y]);cutcount++;uint32_t good=full;for(int k=0;k<len;k++)if(!cut.add(small[off+k],1u<<k))good&=~(1u<<k);size_t pos=0;uint64_t num=0;for(auto [d,mask]:cand){mask&=good;if(mask)mask=cut.test(d,mask);if(mask){cand[pos++]={d,mask};num+=__builtin_popcount(mask);}}cand.resize(pos);if(no++==0)after1+=num;}
 for(auto [d,mask]:cand){afterpair+=__builtin_popcount(mask);while(mask){int k=__builtin_ctz(mask);mask&=mask-1;if(survives({b,c,d,small[off+k]})){cout<<"UNRESOLVED "<<b<<' '<<c<<' '<<d<<' '<<small[off+k]<<" ratios "<<rep[b]<<' '<<rep[c]<<' '<<rep[d]<<' '<<rep[small[off+k]]<<endl;final++;}}}
 }
 }
 if((ix-lo)%20==0)cerr<<"progress "<<ix<<" initial "<<initial<<" after1 "<<after1<<" afterpair "<<afterpair<<" final "<<final<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
 cout<<"DONE "<<mode<<' '<<lo<<' '<<hi<<" initial "<<initial<<" after1 "<<after1<<" afterpair "<<afterpair<<" final "<<final<<" cuts "<<cutcount<<endl;return final?2:0;
}
