#include <bits/stdc++.h>
using namespace std; using ll=long long; using V=array<ll,4>;
V operator+(V a,const V&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;} V operator-(V a,const V&b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
V tx(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
int pc(int a){return __builtin_popcount((unsigned)a);}struct VH{size_t operator()(const V&a) const{uint64_t z=0x9e3779b97f4a7c15ULL;for(auto v:a){uint64_t x=v+0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;z^=x^(x>>31);z=rotl(z,17)*0x9e3779b97f4a7c15ULL;}return z;}};
struct Shape{int b,s,t,e,shorts;vector<int>D;};
vector<Shape> shapes(int q){vector<Shape>out;vector<int>D(q);for(int i=0;i<q;i++)D[i]=1<<i;out.push_back({0,0,0,q,0,D});for(int b=0;b<=q;b++)if(b!=1)for(int t=0;t+b<=q;t++)if(t!=1)for(int s=1;b+t+s<=q;s++)if(b+t+s>=2){int e=q-b-t-s;for(int sh=0;sh<(1<<max(0,s-2));sh++){if(sh&(sh<<1))continue;D.assign(q,0);for(int i=0;i<q;i++)D[i]=1<<i;for(int i=0;i<b;i++)D[i]|=1<<b;for(int i=b;i<b+s-1;i++)D[i]|=1<<(i+1);for(int i=b+s;i<b+s+t;i++)D[b+s-1]|=1<<i;for(int i=0;i<s-2;i++)if(sh>>i&1)D[b+i]|=1<<(b+i+2);out.push_back({b,s,t,e,sh,D});}}return out;}
V T[16][16];void init(){T[0][0]={1,0,0,0};for(int i=1;i<16;i++)T[i][0]=tx(T[i-1][0]);for(int i=0;i<16;i++)for(int j=1;j<16;j++)T[i][j]=T[i][j-1]+tx(T[i][j-1]);}
struct Term {V v;int A,B,u;};
struct Data{V base{};vector<Term>terms;int q,p,h;vector<int>bad,edgeless,DN;};
Data make(const Shape&shape,int r,int q,int dmin,int dmax,bool upper){int p=r-q,h=23-r-q,N=1<<q,all=N-1;Data o;o.q=q;o.p=p;o.h=h;o.DN.assign(N,0);auto&D=shape.D;for(int S=1;S<N;S++){int bit=S&-S,i=__builtin_ctz((unsigned)bit);o.DN[S]=o.DN[S^bit]|D[i];}for(int S=0;S<N;S++){if(o.DN[S]==S){bool cross=false;for(int i=0;i<q;i++)if(!(S>>i&1)&&(D[i]&S))cross=true;if(cross)o.bad.push_back(S);else o.edgeless.push_back(S);}o.base=o.base+T[pc(S)][r-pc(o.DN[S])];}
 vector<V>g(N);vector<int>maxsize(N);vector<char>ok(N);
 for(int B=0;B<N;B++){fill(ok.begin(),ok.end(),1);if(upper)for(int S:o.edgeless)if((S&B)==S){int req=all^S;for(int A=req;;A=(A+1)|req){ok[A]=0;if(A==all)break;}}
 for(int u=0;u<=p;u++){for(int S=0;S<N;S++){int k=pc(B&~o.DN[S])+u;g[S]=T[pc(S)+1][k];maxsize[S]=pc(S)+1+k;}for(int b=0;b<q;b++)for(int S=0;S<N;S++)if(S>>b&1){g[S]=g[S]+g[S^(1<<b)];maxsize[S]=max(maxsize[S],maxsize[S^(1<<b)]);}for(int A=0;A<N;A++)if(ok[A]&&pc(A)>=dmin&&pc(A)<=dmax&&maxsize[A]<=r)o.terms.push_back({g[A],A,B,u});}}
 return o;}
// Check exact lower service at each nonempty unmarked cut for a tuple of mark terms.
bool service(const Data&d,const Shape&s,const vector<Term>&ts){int all=(1<<d.q)-1;for(int S:d.bad){int row=-1,col=-1;bool rowsame=true,colsame=true;for(int i=0;i<d.q;i++)if(!(S>>i&1)){int v=s.D[i]&S;while(v){int j=__builtin_ctz((unsigned)v);v&=v-1;if(row<0){row=i;col=j;}else{rowsame&=(row==i);colsame&=(col==j);}}}bool good=false;for(auto&t:ts){int a=(all^S)&~t.A,b=S&~t.B;if((a|b)==0||(b==0&&rowsame&&a==(1<<row))||(a==0&&colsame&&b==(1<<col))){good=true;break;}}if(!good)return false;}return true;}
struct UV{V v;int md,mu;vector<int>ids;};
vector<UV> collect(const Data&d){map<V,int>ix;vector<UV>a;for(int i=0;i<(int)d.terms.size();i++){auto&t=d.terms[i];auto it=ix.find(t.v);int j;if(it==ix.end()){j=a.size();ix[t.v]=j;a.push_back({t.v,pc(t.A),d.p-t.u,{}});}else j=it->second;a[j].md=max(a[j].md,pc(t.A));a[j].mu=max(a[j].mu,d.p-t.u);a[j].ids.push_back(i);}return a;}
int main(int argc,char**argv){init();int q=atoi(argv[1]),dmin=atoi(argv[2]),dmax=atoi(argv[3]);auto ss=shapes(q);int start=argc>4?atoi(argv[4]):0,end=argc>5?atoi(argv[5]):ss.size();cout<<"SHAPES "<<ss.size()<<endl;int dL=argc>6?atoi(argv[6]):0,r=argc>7?atoi(argv[7]):12;bool upper=argc>8?atoi(argv[8]):q==8;ll totalhits=0,totalafter=0;for(int ix=start;ix<min((int)ss.size(),end);ix++){auto&sh=ss[ix];auto d=make(sh,r,q,dmin,dmax,upper);auto a=collect(d);int n=a.size();V target=V{}-d.base;unordered_map<V,int,VH>ind;ind.reserve(n*2);for(int i=0;i<n;i++)ind[a[i].v]=i;ll hits=0,after=0;vector<int> witness;
 auto reporthit=[&](vector<int> ids){hits++;int md=0,mu=0;for(int i:ids){md+=a[i].md;mu+=a[i].mu;}if(md<dL||mu<d.p)return;after++;if(witness.empty())witness=ids;};
 if(d.h==2){for(int i=0;i<n;i++){auto it=ind.find(target-a[i].v);if(it!=ind.end()&&it->second>=i)reporthit({i,it->second});}}
 else if(d.h==3){for(int i=0;i<n;i++)for(int j=i;j<n;j++){auto it=ind.find(target-a[i].v-a[j].v);if(it!=ind.end()&&it->second>=j)reporthit({i,j,it->second});}}
 else if(d.h==4){unordered_map<V,vector<pair<int,int>>,VH>pairs;pairs.reserve((ll)n*(n+1)/2);for(int i=0;i<n;i++)for(int j=i;j<n;j++)pairs[a[i].v+a[j].v].push_back({i,j});for(int i=0;i<n;i++)for(int j=i;j<n;j++){auto it=pairs.find(target-a[i].v-a[j].v);if(it==pairs.end())continue;for(auto [k,l]:it->second)if(k>=j)reporthit({i,j,k,l});}}
 else abort();totalhits+=hits;totalafter+=after;cout<<"SHAPE "<<ix<<" bste "<<sh.b<<","<<sh.s<<","<<sh.t<<","<<sh.e<<","<<sh.shorts<<" bad "<<d.bad.size()<<" edgefree "<<d.edgeless.size()<<" base ";for(auto v:d.base)cout<<v<<",";cout<<" terms "<<d.terms.size()<<" unique "<<n<<" hits "<<hits<<" after "<<after<<endl;if(!witness.empty()){cout<<"HIT residues:";for(int i:witness){cout<<" [";for(ll v:a[i].v)cout<<v<<",";cout<<";"<<a[i].ids.size()<<";"<<a[i].md<<";"<<a[i].mu<<"]";}cout<<endl;}}
 cout<<"TOTAL hits "<<totalhits<<" after "<<totalafter<<endl;
}
