// Exhaustive q=4,m=10 four-pencil carrier cover with quadratic subfield
// pencil. All other pencils arbitrary in mode "all"; default restricts
// the second pencil to GF(4^5).
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using U=uint64_t;
constexpr int q=4,m=10,N=1<<(2*m),M=N-1,P=M/3,S=M/15,even=0x55555555;
int scale(int x,int a){if(!a)return 0;if(a==1)return x;int lo=x&even,hi=(x>>1)&even,y=hi|((lo^hi)<<1);return a==2?y:y^x;}
vector<int> ex(2*M),lg(N,-1),lp(N,-1),cls(N,-1),rep,fr,omin,quot(P,-1);int poly,Lid;
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}int inv(int a){assert(a);return ex[M-lg[a]];}
int shmul(int x,int p){return ((x<<2)&M)^scale(p,x>>(2*m-2));}int diff(int a,int b){int d=a-b;return d<0?d+P:d;}
int norm(int x){assert(x);int i=(31-__builtin_clz((unsigned)x))/2,d=(x>>(2*i))&3;return scale(x,d==1?1:5-d);}
int red(int x,const array<int,m>&e){for(int i=m-1;i>=0;i--)if(e[i])x^=scale(e[i],x>>(2*i)&3);return x;}
bool add(int x,array<int,m>&e){x=red(x,e);if(!x)return false;int i=(31-__builtin_clz((unsigned)x))/2;e[i]=norm(x);return true;}
vector<int> basis(const vector<int>&v,array<int,m>&e){vector<int>b;for(int x:v)if(add(x,e))b.push_back(x);return b;}
vector<int> points(int d){vector<int> v;for(int i=1;i<(1<<(2*d));i++)if(norm(i)==i)v.push_back(i);return v;}
vector<int> coeff[5];vector<array<int,2>> lines[5];
void setup(){
 for(int p=1;p<N;p++){if(p%4==0)continue;int x=1,k=0;do{x=shmul(x,p);k++;}while(x!=1&&x&&k<M);if(k!=M||x!=1)continue;poly=p;for(k=0;k<M;k++){assert(lg[x]<0);ex[k]=ex[k+M]=x;lg[x]=k;lp[x]=k%P;x=shmul(x,p);}assert(x==1);break;}assert(poly);
 for(int r=4;r<N;r++)if(cls[r]<0){int k=rep.size();rep.push_back(r);vector<int>v{r};cls[r]=k;for(size_t i=0;i<v.size();i++){int x=v[i];for(int y:{x^1,scale(x,2),inv(x)})if(cls[y]<0){assert(y>=4);cls[y]=k;v.push_back(y);}}assert(v.size()==12||v.size()==60);if(v.size()==12)Lid=k;}
 assert(rep.size()==17477);int small=0;for(int r:rep)if(lg[r]*1023LL%M==0)small++;assert(small==17);assert(lg[rep[Lid]]*15LL%M==0);
 fr.resize(rep.size());for(int i=0;i<(int)rep.size();i++)fr[i]=cls[ex[4LL*lg[rep[i]]%M]];for(int i=0;i<P;i++)quot[i]=cls[ex[i]]; omin.resize(rep.size()); for(int i=0;i<(int)rep.size();i++){int x=i,lo=i;for(int k=0;k<m;k++){x=fr[x];lo=min(lo,x);}assert(x==i);omin[i]=lo;}
 for(int d:{3,4}){coeff[d]=points(d);int h=coeff[d].size();vector<int>pi(1<<(2*d),-1);for(int i=0;i<h;i++)for(int s=1;s<4;s++)pi[scale(coeff[d][i],s)]=i;vector<vector<char>>used(h,vector<char>(h));for(int i=0;i<h;i++)for(int j=0;j<i;j++)if(!used[i][j]){int a=coeff[d][i],b=coeff[d][j];int p[5]={i,j,pi[a^b],pi[a^scale(b,2)],pi[a^scale(b,3)]};for(int u:p)for(int v:p)if(u!=v)used[u][v]=1;lines[d].push_back({i,j});}assert(lines[d].size()==(d==3?21:357));}
 cerr<<"primitive modulus lower="<<poly<<" classes="<<rep.size()<<" quadratic id="<<Lid<<" ratio="<<rep[Lid]<<"\n";
}
void pointlogs(const vector<int>&b,int *logs){int s[256];s[0]=0;int len=1,j=0;for(int k=0;k<(int)b.size();k++){int a=b[k];for(int i=0;i<len;i++){s[len+i]=s[i]^a;logs[j++]=lp[s[len+i]];assert(logs[j-1]>=0);}if(k+1<(int)b.size()){int a2=scale(a,2),a3=a^a2;for(int i=0;i<len;i++){s[2*len+i]=s[i]^a2;s[3*len+i]=s[i]^a3;}}len*=4;}assert(j==(b.size()==3?21:85));}
// points() order agrees with pointlogs: highest nonzero digit is 1.
vector<int> incident(const vector<int>&b){int logs[85];pointlogs(b,logs);vector<int>v;v.reserve(lines[b.size()].size());for(auto l:lines[b.size()]){int c=quot[diff(logs[l[0]],logs[l[1]])];assert(c>=0);v.push_back(c);}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
struct Cover {
 int n,w,active;vector<U> tab,bits;vector<int> ids,idx;vector<char>live;vector<array<int,2>>tail;bool sparse=false;U visited=0,remain=0;
 Cover(const vector<char>&bad){idx.assign(rep.size(),-1);for(int i=0;i<(int)bad.size();i++)if(!bad[i]){idx[i]=ids.size();ids.push_back(i);}n=ids.size();w=(n+63)/64;tab.assign((size_t)n*w,0);bits.resize(w);live.assign(n,1);active=n-1;live[n-1]=0;for(int i=0;i<n;i++){U*p=&tab[(size_t)i*w];for(int j=i+1;j<n;j++)p[j/64]|=1ULL<<(j%64);}remain=U(n)*(n-1)/2;}
 void maketail(){tail.clear();remain=0;for(int i=0;i<n;i++)if(live[i]){U*p=&tab[(size_t)i*w];for(int k=i/64;k<w;k++){U x=p[k];remain+=__builtin_popcountll(x);if(remain<=4096)while(x){int j=k*64+__builtin_ctzll(x);tail.push_back({i,j});x&=x-1;}}}sparse=remain<=4096;if(!sparse)tail.clear();}
 bool visit(const vector<int>&b){visited++;auto v=incident(b);fill(bits.begin(),bits.end(),0);vector<int>inc;inc.reserve(v.size());for(int c:v)if(idx[c]>=0){int j=idx[c];inc.push_back(j);bits[j/64]|=1ULL<<(j%64);}if(sparse){size_t z=0;for(auto p:tail){if((bits[p[0]/64]>>(p[0]%64)&1)&&(bits[p[1]/64]>>(p[1]%64)&1))continue;tail[z++]=p;}tail.resize(z);remain=z;return z==0;}
 for(int i:inc)if(live[i]){U*p=&tab[(size_t)i*w];U any=0;for(int j=i/64;j<w;j++){p[j]&=~bits[j];any|=p[j];}if(!any){live[i]=0;active--;}}
 if(!active){remain=0;return true;}if(visited%256==0){maketail();if(sparse&&!remain)return true;}return false;
 }
 void finish(){if(!sparse)maketail();}
};
void run(int b,bool canonical){int l=rep[Lid],r=rep[b];assert(b!=Lid);int A[5]={1,r,r^1,r^2,r^3};vector<int>exc;vector<vector<int>>bases;vector<array<int,m>>ech;
 for(int v:A)exc.push_back(lg[inv(v)]%S);sort(exc.begin(),exc.end());exc.erase(unique(exc.begin(),exc.end()),exc.end());assert(exc.size()==5);
 vector<char>bad(rep.size(),0);bad[Lid]=bad[b]=1;
 for(int t:exc){int u=ex[t];array<int,m>e{};auto bs=basis({1,l,u,mul(u,r)},e);assert(bs.size()==3);for(int c:incident(bs))bad[c]=1;bases.push_back(bs);ech.push_back(e);}
 if(canonical)for(int i=0;i<(int)bad.size();i++)if(omin[i]<b)bad[i]=1; int eligible=count(bad.begin(),bad.end(),0); if(eligible<2){cout<<"RESULT B="<<b<<" r="<<r<<" generic=0 extension=0 remaining=0 candidates="<<eligible<<" sec=0"<<endl;return;} Cover c(bad);cerr<<"B id="<<b<<" ratio="<<r<<" candidate classes="<<c.n<<" pairs="<<c.remain<<" exceptional="<<exc.size()<<"\n";
 auto start=chrono::steady_clock::now();bool done=false;U generic=0,extension=0;
 int stride=97;while(gcd(stride,S)!=1)stride+=2;for(int i=0,t=(b*193LL)%S;i<S;i++,t=(t+stride)%S){if(binary_search(exc.begin(),exc.end(),t))continue;int u=ex[t];generic++;if(c.visit({1,l,u,mul(u,r)})){done=true;break;}if(generic%10000==0)cerr<<"generic="<<generic<<" uncovered(last census)="<<c.remain<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
 if(!done)for(int k=0;k<(int)exc.size()&&!done;k++){vector<int>v{0};for(int i=0;i<m;i++)if(!ech[k][i]){int n=v.size();for(int a=1;a<4;a++)for(int j=0;j<n;j++)v.push_back(v[j]^(a<<(2*i)));}for(int x:v)if(x&&norm(x)==x){auto bs=bases[k];bs.push_back(x);extension++;if(c.visit(bs)){done=true;break;}}}
 c.finish();cout<<"RESULT B="<<b<<" r="<<r<<" generic="<<generic<<" extension="<<extension<<" remaining="<<c.remain<<" candidates="<<c.n<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 if(c.remain){assert(c.sparse);for(auto p:c.tail)cout<<"WITNESS ratios "<<l<<" "<<r<<" "<<rep[c.ids[p[0]]]<<" "<<rep[c.ids[p[1]]]<<"\n";}
}
int main(int argc,char**argv){setup();vector<int>bs;bool all=argc>1&&string(argv[1])=="all";for(int b=0;b<(int)rep.size();b++)if(b!=Lid&&omin[b]==b&&(all||lg[rep[b]]*1023LL%M==0))bs.push_back(b);cerr<<"Frobenius minima count="<<bs.size()<<"\n";if(all){int from=argc>2?stoi(argv[2]):0,to=argc>3?stoi(argv[3]):bs.size();assert(from>=0&&from<to&&to<=(int)bs.size());for(int i=from;i<to;i++)run(bs[i],true);cout<<"DONE "<<from<<":"<<to<<" of "<<bs.size()<<endl;}else if(argc>1)run(stoi(argv[1]),false);else for(int b:bs)run(b,false);}
