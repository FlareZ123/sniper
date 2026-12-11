#define main generate_main
#include "check_k5_canon_agent93.cpp"
#undef main
#include <set>
#include <map>
using W=__uint128_t;
using A12=array<U,12>;
constexpr U ALL=1023;
constexpr V ALL45=(1ull<<45)-1;
V pm[1024];
struct Cuts{U vertices=0;V pairs=0;};
Cuts baseCuts(const Adj&a){Cuts c;auto add=[&](U x){U s=ALL^x;c.vertices|=s;c.pairs|=pm[s];};for(int i=0;i<10;i++){if(pc(a[i])==6)add(a[i]|(1u<<i));for(int j=i+1;j<10;j++){U s=a[i]&a[j];if(pc(s)==5)add(s|(1u<<i)|(1u<<j));if(pc(s)>=4)for(int k=j+1;k<10;k++){U t=s&a[k];if(pc(t)==4)add(t|(1u<<i)|(1u<<j)|(1u<<k));}}}return c;}
struct Root{U T=0;V p6=0,p5=0;bool bad7=false,bad6=false;};
Root operator|(const Root&a,const Root&b){return {U(a.T|b.T),a.p6|b.p6,a.p5|b.p5,a.bad7||b.bad7,a.bad6||b.bad6};}
W encode12(const A12&a,const Part&p){W x=0;int k=0;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++,k++)if(a[low(p[i])]&p[j])x|=W(1)<<k;return x;}
Part refine12(const A12&a,Part p){for(;;){Part q;for(U c:p){if(pc(c)==1){q.push_back(c);continue;}array<pair<V,U>,12>s{};int z=0;for(U t=c;t;t&=t-1){U b=t&-t;V sig=0;for(U d:p)sig=(sig<<4)|pc(a[low(b)]&d);s[z++]={sig,b};}sort(s.begin(),s.begin()+z);U curr=s[0].second;for(int i=1;i<z;i++){if(s[i].first!=s[i-1].first){q.push_back(curr);curr=0;}curr|=s[i].second;}q.push_back(curr);}if(q.size()==p.size())return q;p=move(q);}}
W canonrec12(const A12&a,Part p){p=refine12(a,move(p));if(p.size()==12)return encode12(a,p);int best=13,at=-1;for(int i=0;i<(int)p.size();i++){int c=pc(p[i]);if(c>1&&c<best){best=c;at=i;}}U c=p[at],tried=0;W ans=~W(0);for(U t=c;t;t&=t-1){U b=t&-t;int v=low(b);bool twin=false;for(U s=tried;s;s&=s-1){U b2=s&-s;if(((a[v]^a[low(b2)])&~(b|b2))==0){twin=true;break;}}if(twin)continue;tried|=b;Part q=p;q[at]=b;q.insert(q.begin()+at+1,c^b);ans=min(ans,canonrec12(a,move(q)));}return ans;}
W canon12(const A12&a){array<U,12> by{};for(int i=0;i<12;i++)by[pc(a[i])]|=1u<<i;Part p;for(U c:by)if(c)p.push_back(c);return canonrec12(a,move(p));}
// Independently validate a generated critical complement by all size-8 and size-7 induced subgraphs.
bool independent(const A12&a){W cover=0,g=0;auto pairmask=[](U S){W x=0;int k=0;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++,k++)if((S>>i&1)&&(S>>j&1))x|=W(1)<<k;return x;};int k=0;for(int i=0;i<12;i++)for(int j=i+1;j<12;j++,k++)if(!(a[i]>>j&1))g|=W(1)<<k;
 for(U S=0;S<4096;S++){int c=pc(S);if(c!=7&&c!=8)continue;U seen=S&-S,front=seen;while(front){int i=low(front);front&=front-1;U next=(S&~seen)&~a[i];seen|=next;front|=next;}if(seen!=S){if(c==8)return false;cover|=pairmask(4095^S);}}
 return !(g&~cover);}
int main(int argc,char**argv){if(argc!=4)return 1;long long start=stoll(argv[1]),end=stoll(argv[2]);ifstream in("p12_parents.bin",ios::binary);if(!in)return 2;in.seekg(start*8);for(U s=0;s<1024;s++){int k=0;for(int i=0;i<10;i++)for(int j=i+1;j<10;j++,k++)if((s>>i&1)&&(s>>j&1))pm[s]|=1ull<<k;}set<W> types;long long parents=0,capParents[7]{},rootChoices[7]{},rootPairs[7]{},validPairs[7]{},crit[7]{};
 for(V x;parents<end-start&&in.read((char*)&x,8);){parents++;Adj p=decode(x,10);int deg[10],maxdeg=0;for(int i=0;i<10;i++){deg[i]=pc(p[i]);maxdeg=max(maxdeg,deg[i]);}Cuts base=baseCuts(p);assert(base.vertices&&base.pairs);
 for(int cap=5;cap<=6;cap++){if(maxdeg>cap)continue;U free=0,once=0;for(int i=0;i<10;i++){if(deg[i]<cap)free|=1u<<i;if(deg[i]==cap-1)once|=1u<<i;}if(cap==6&&pc(free)<6)continue;capParents[cap]++;
 // All root-cut data via subset-OR over the free vertices.
 int vv[10],ell=0;for(U s=free;s;s&=s-1)vv[ell++]=low(s);int lim=1<<ell;U exp[1024],common[1024],one[1024];Root data[1024];int compress[1024];exp[0]=0;common[0]=ALL;one[0]=0;compress[0]=0;data[0]={};
 for(int s=1;s<lim;s++){int i=__builtin_ctz((unsigned)s),t=s&(s-1);exp[s]=exp[t]|(1u<<vv[i]);compress[exp[s]]=s;common[s]=common[t]&p[vv[i]];one[s]=one[t]|((once>>vv[i]&1)?(1u<<i):0);int sz=pc(s)+pc(common[s]);U cut=ALL^(exp[s]|common[s]);data[s]={U(sz==6?cut:0),sz==6?pm[cut]:0,sz==5?pm[cut]:0,sz>=7,sz>=6};}
 for(int i=0;i<ell;i++)for(int s=0;s<lim;s++)if(s>>i&1)data[s]=data[s]|data[s^(1<<i)];
 int required[1024];bool usable[1024];for(int s=0;s<lim;s++){U need=ALL^(base.vertices|data[s].T);usable[s]=pc(s)<=cap&&!data[s].bad7&&!(need&~free)&&pc(need)<=cap;required[s]=usable[s]?compress[need]:0;}
 for(int s=0;s<lim;s++){if(!usable[s]||(cap==6&&pc(s)!=6))continue;rootChoices[cap]++;int allowed=(lim-1)^one[s],must=required[s];if(must&~allowed)continue;int opt=allowed^must;
 for(int sub=opt;;sub=(sub-1)&opt){int t=sub|must;if(usable[t]&&!(required[t]&~s)&&!(data[s&t].bad6)&&((cap==6&&pc(t)<6)||s<=t)){rootPairs[cap]++;V cov=base.pairs|data[s].p6|data[t].p6|data[s&t].p5;if(!((ALL45^x)&~cov)){crit[cap]++;A12 a{};for(int i=0;i<10;i++){a[i]=p[i];if(exp[s]>>i&1)a[i]|=1u<<10;if(exp[t]>>i&1)a[i]|=1u<<11;}a[10]=exp[s];a[11]=exp[t];W y=canon12(a);if(types.insert(y).second){assert(independent(a));validPairs[cap]++;}}}if(!sub)break;}
 }
 }
 if(parents%250000==0)cerr<<"at "<<start+parents<<" types="<<types.size()<<" pairs="<<rootPairs[5]+rootPairs[6]<<endl;
 }
 assert(parents==end-start);ofstream f(argv[3],ios::binary);for(W x:types)f.write(reinterpret_cast<const char*>(&x),16);cout<<"range="<<start<<":"<<end<<" parents="<<parents<<" types="<<types.size()<<endl;for(int cap=5;cap<=6;cap++)cout<<"cap="<<cap<<" parents="<<capParents[cap]<<" rootChoices="<<rootChoices[cap]<<" validRootPairs="<<rootPairs[cap]<<" criticalLabeled="<<crit[cap]<<" newTypes="<<validPairs[cap]<<endl;
}
