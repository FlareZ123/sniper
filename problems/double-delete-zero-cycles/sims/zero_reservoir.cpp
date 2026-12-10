// Exact finite-state decimal-doubling boundary census and drift certificates.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
const U P10[]={1,10,100,1000,10000,100000,1000000,10000000,100000000,1000000000,10000000000ULL,100000000000ULL,1000000000000ULL,10000000000000ULL,100000000000000ULL,1000000000000000ULL,10000000000000000ULL,100000000000000000ULL};
const string words[]={"1","118279569892473","139784946236559","142857","167","167919799498746867","16796671866874674986999479979199","179","179487","18699","187","199","2","3","334","33437337493499739989599583983359","335839598997493734","337","349","34959","358","358974","359","37398","374","397","398","4","467","479","47967","487","497","499","5","589","599","6","668","679","698","7","799","8","899","9"};
vector<string> P; int nextp[249],rl[249],rr[249],typ[249]; int types=0;
string rot(string s,int k){return s.substr(k)+s.substr(0,k);} 
void init(){set<string> S;for(auto w:words)for(int j=0;j<(int)w.size();j++)S.insert(rot(w,j));P.assign(S.begin(),S.end());assert(P.size()==249);map<string,int>M;for(int i=0;i<249;i++)M[P[i]]=i;for(int i=0;i<249;i++){auto s=P[i],t=s;for(int j=0;j<(int)s.size();j++){int d=(2*(s[j]-'0')+(s[(j+1)%s.size()] >= '5'))%10;assert(d>0);t[j]='0'+d;}nextp[i]=M.at(t);rl[i]=M.at(rot(s,1%s.size()));rr[i]=M.at(rot(s,s.size()-1));typ[i]=-1;}
for(int i=0;i<249;i++)if(typ[i]<0){vector<int>q={i};typ[i]=types;for(size_t j=0;j<q.size();j++)for(int k:{nextp[q[j]],rl[q[j]],rr[q[j]]}){if(typ[k]<0){typ[k]=types;q.push_back(k);}else assert(typ[k]==types);}types++;}}
int digits(U x){int l=0;while(x){x/=10;l++;}return l;}
U key(int p,U x){assert(x<P10[17]&&p>=0&&p<249);
 assert(x<=(UINT64_MAX-249)/256);return 256*x+p+1;}
int pid(U k){return (k&255)-1;}U defect(U k){return k>>8;}
U normalize(int p,U x,bool left){if(left){while(x&&int(x%10)==P[p].back()-'0'){x/=10;p=rr[p];}}else{int l=digits(x);while(l&&int(x/P10[l-1])==P[p][0]-'0'){x%=P10[l-1];l--;p=rl[p];}}return key(p,x);}
int maxdef=0;
pair<U,int> step(U k,bool left){int p=pid(k),q=nextp[p];U x=defect(k),out=0;int len=digits(x),kept=0,dead=0,born=0,c=left?(P[p][0]>='5'):0;U y=x;for(int i=0;i<len;i++){int d=y%10;y/=10;int a=(2*d+c)%10;c=d>=5;if(a){assert(kept<17);out+=a*P10[kept++];}else dead++;}if(left){born=c;if(born){assert(kept<17);out+=P10[kept++];}}else{int d=P[p].back()-'0',a=(2*d+c)%10;if(a){assert(kept<17);out+=a*P10[kept++];}else dead++;q=rr[q];}U z=normalize(q,out,left);maxdef=max(maxdef,digits(defect(z)));assert(typ[pid(z)]==typ[p]);return {z,born-dead};}
struct Table{vector<U>K,V;U mask,used=0;Table(int bits):K(U(1)<<bits),V(U(1)<<bits),mask(K.size()-1){} static U hash(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}size_t pos(U k){size_t i=hash(k)&mask;while(K[i]&&K[i]!=k)i=(i+1)&mask;return i;}void add(U k,U v){size_t i=pos(k);if(!K[i]){K[i]=k;used++;if(used*5>K.size()*4){cerr<<"CAPACITY exhausted at "<<used<<"\n";exit(2);}}V[i]=v;}bool has(U k){return K[pos(k)]!=0;}U get(U k){auto i=pos(k);assert(K[i]);return V[i];}};
struct Stats{U seeds=0;int maxpre=0,H=0;};
const U ACTIVE=1ULL<<63;
int main(int argc,char**argv){init();bool left=argc<2||string(argv[1])=="L";int K=argc>2?atoi(argv[2]):3,bits=argc>3?atoi(argv[3]):23,only=argc>4?atoi(argv[4]):-1;assert(K>=0&&K<=6&&bits>=20&&bits<=27);Table tab(bits);vector<pair<U,int>> path;map<pair<int,int>,U> cyclecounts;vector<Stats>stats(types);int scale=left?6:48,offset=left?-1:11;U seeds=0;int Hmax=0,premax=0,ncycles=0,maxperiod=0;int maxnum=-1,mxden=1,minnum=1,minden=1;auto adjust=[&](int w){return scale*w+offset;};
 auto solve=[&](U start){path.clear();U k=start;while(!tab.has(k)){assert(path.size()<1000000);tab.add(k,ACTIVE|path.size());maxdef=max(maxdef,digits(defect(k)));auto [z,w]=step(k,left);path.push_back({k,w});k=z;}
 U info=tab.get(k);int pos=path.size();if(info&ACTIVE){pos=info&~ACTIVE;assert(pos<(int)path.size()&&path[pos].first==k);int n=path.size()-pos,delta=0;for(int j=pos;j<(int)path.size();j++)delta+=path[j].second;assert(scale*delta+offset*n<=0);ncycles++;maxperiod=max(maxperiod,n);cyclecounts[{n,delta}]++;if(ncycles==1||((int64_t)delta*mxden>(int64_t)maxnum*n)){maxnum=delta;mxden=n;}if(ncycles==1||((int64_t)delta*minden<(int64_t)minnum*n)){minnum=delta;minden=n;}
 vector<int>a(2*n+1);for(int j=0;j<2*n;j++)a[j+1]=a[j]+adjust(path[pos+j%n].second);
 vector<int>dq(2*n+1);int h=0,t=0;for(int j=0;j<=2*n;j++){while(h<t&&a[dq[t-1]]<=a[j])t--;dq[t++]=j;if(j>=n){int i=j-n;while(h<t&&dq[h]<i)h++;if(i<n){int H=a[dq[h]]-a[i];assert(H>=0);tab.add(path[pos+i].first,H);}}}info=tab.get(k);}
 int H=info&0xffffffffU,pre=info>>32;for(int j=pos-1;j>=0;j--){H=max(0,adjust(path[j].second)+H);pre++;tab.add(path[j].first,(U(pre)<<32)|U(H));}
 auto v=tab.get(start);assert(!(v&ACTIVE));int hp=v&0xffffffffU,pr=v>>32;Hmax=max(Hmax,hp);premax=max(premax,pr);auto &s=stats[typ[pid(start)]];s.seeds++;s.H=max(s.H,hp);s.maxpre=max(s.maxpre,pr);seeds++;
 };
 auto rec=[&](auto&&self,int p,U x,int l)->void{if(left||x==0||x%2==0)solve(normalize(p,x,left));if(l==K)return;for(int d=1;d<=9;d++)self(self,p,10*x+d,l+1);};
 for(int p=0;p<249;p++){if(only>=0&&typ[p]!=only)continue;rec(rec,p,0,0);if(p%20==19)cerr<<"progress "<<p+1<<" seeds "<<seeds<<" states "<<tab.used<<" cycles "<<ncycles<<" H "<<Hmax<<" maxdef "<<maxdef<<"\n";}
 for(size_t i=0;i<tab.K.size();i++)if(tab.K[i]){U k=tab.K[i],v=tab.V[i];assert(!(v&ACTIVE));auto [z,w]=step(k,left);U vz=tab.get(z);assert(!(vz&ACTIVE));assert((int)(v&0xffffffffU)>=adjust(w)+(int)(vz&0xffffffffU));}
 cout<<(left?"L":"R")<<" K="<<K<<" only="<<only<<" seeds="<<seeds<<" states="<<tab.used<<" cycles="<<ncycles<<" maxdef="<<maxdef<<" maxpre="<<premax<<" maxperiod="<<maxperiod<<" Hmax="<<Hmax<<" drift_min="<<minnum<<"/"<<minden<<" drift_max="<<maxnum<<"/"<<mxden<<" types="<<types<<"\n";
 for(int i=0;i<types;i++)cout<<"type "<<i<<" seeds "<<stats[i].seeds<<" H "<<stats[i].H<<" maxpre "<<stats[i].maxpre<<"\n";
 for(auto [nd,num]:cyclecounts)cout<<"cycle "<<nd.first<<" "<<nd.second<<" "<<num<<"\n";
}
