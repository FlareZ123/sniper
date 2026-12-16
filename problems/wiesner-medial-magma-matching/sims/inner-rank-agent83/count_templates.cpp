#include <bits/stdc++.h>
using namespace std;
using ll=long long;
int F(int u,int v,int mode){if(mode==4)return u&v;int a=u&1,b=u>>1,c=v&1,d=v>>1,x=a*c,y=b*d,z=a*d^b*c;if(mode==0)return x+2*z;if(mode==1)return (x^z)+2*z;if(mode==2)return x+2*y;return (x^z)+2*(y^z);}
int H(int v,int w,int mode){if(mode==4)return v&w;int a=v&1,b=v>>1,c=w&1,d=w>>1;return mode==0?(a*d^b*c):(a*c^b*d);}
struct T{int mode,U,V,c,d;vector<int> W;};
struct Cat{int num,u,v;int low[16]{},cap[16]{},mass[4]{};};
struct Search{
 T t;int n,m,R,N;int B[16]{},A[4]{},Bu[4]{},Mv[4]{},S[4]{};int label[16]{},cidx,didx;ll total=0,passed=0,rej[6]{};int bestScore=-1;vector<int> best;ostream* out=nullptr;
 bool test(){++total;
  int Ftot[4][4]{},Fmix[4][4]{},deg[4]{};
  for(int u=0;u<4;++u)for(int w=0;w<4;++w){Ftot[u][F(u,w,t.mode)]+=S[w];Fmix[u][F(u,w,t.mode)]+=A[w];deg[u]+=Mv[w]*H(u,w,t.mode);}
  vector<Cat> C;for(int u=0;u<4;++u)if(A[u]){Cat z;z.num=A[u];z.u=u;z.v=-1;for(int g=0;g<4;++g)z.mass[g]=Ftot[u][g];C.push_back(z);}for(int i=0;i<16;++i)if(B[i]){Cat z;z.num=B[i];z.u=i%4;z.v=i/4;z.low[cidx]=m-deg[z.v];z.low[didx]=deg[z.v];for(int g=0;g<4;++g)z.mass[g]=Ftot[z.u][g];C.push_back(z);}
  const int k=C.size();int base[12][12]{},outside[4][12][12]{};
  for(auto &z:C){for(int g=0;g<4;++g)if(Mv[g]==1){for(int c=0;c<m;++c)if(label[c]==g)z.low[c]=z.mass[g];}
   for(int c=0;c<m;++c){int s=0;for(int d=0;d<m;++d)if(c!=d&&label[d]==label[c])s+=z.low[d];z.cap[c]=z.mass[label[c]]-s;if(z.cap[c]<z.low[c]){++rej[0];return false;}}
  }
  for(int i=0;i<k;++i)for(int j=i;j<k;++j)if(i!=j||C[i].num>=2){int sum=0;int b[4]{};for(int c=0;c<m;++c){int q=min(C[i].low[c],C[j].low[c]);sum+=q;b[label[c]]+=q;}if(sum>R){++rej[1];return false;}base[i][j]=base[j][i]=sum;for(int g=0;g<4;++g)outside[g][i][j]=outside[g][j][i]=sum-b[g];
   for(int c=0;c<m;++c){int q=R-sum+min(C[i].low[c],C[j].low[c]);if(C[j].low[c]>q)C[i].cap[c]=min(C[i].cap[c],q);if(C[i].low[c]>q)C[j].cap[c]=min(C[j].cap[c],q);}
  }
  for(auto &z:C)for(int g=0;g<4;++g){int s=0;for(int c=0;c<m;++c)if(label[c]==g)s+=z.cap[c];if(s<z.mass[g]){++rej[2];return false;}}
  // Threshold-sharing clique bound. Forced row i if all its capped entries below L cannot hold its block mass.
  for(int g=0;g<4;++g)if(Mv[g])for(int L=1;L<=n;++L){int ids[12],num=0;int cand[12]{};for(int i=0;i<k;++i){int s=0,mask=0;for(int c=0;c<m;++c)if(label[c]==g){s+=min(C[i].cap[c],L-1);if(C[i].cap[c]>=L)mask|=1<<c;}if(s<C[i].mass[g]){ids[num++]=i;cand[i]=mask;}}
   // Each selected category internally conflicts when count >=2. Distinct categories conflict on every shared possible high label.
   int good[12],gn=0;for(int z=0;z<num;++z){int i=ids[z];bool clash=C[i].num==1; if(!clash){clash=true;for(int c=0;c<m;++c)if(cand[i]>>c&1){int q=base[i][i]-C[i].low[c]+max(L,C[i].low[c]);if(q<=R){clash=false;break;}}}if(clash)good[gn++]=i;}
   int adj[12]{};for(int a=0;a<gn;++a){int i=good[a];if(C[i].num>__builtin_popcount((unsigned)cand[i])){++rej[3];return false;}for(int b=a+1;b<gn;++b){int j=good[b];bool clash=true;int common=cand[i]&cand[j];for(int c=0;c<m;++c)if(common>>c&1){int z=min(C[i].low[c],C[j].low[c]);if(base[i][j]-z+max(z,L)<=R){clash=false;break;}}if(clash){adj[a]|=1<<b;adj[b]|=1<<a;if(C[i].num+C[j].num>__builtin_popcount((unsigned)(cand[i]|cand[j]))){++rej[3];return false;}}}}
   // Weighted clique/Hall cut for all cliques of size >=3.
   if(gn>=3){auto go=[&](auto&&self,int P,int cnt,int mask)->bool{while(P){int a=__builtin_ctz((unsigned)P);P&=P-1;int i=good[a],cn=cnt+C[i].num,cm=mask|cand[i];if(cn>__builtin_popcount((unsigned)cm))return false;if(!self(self,P&adj[a],cn,cm))return false;}return true;};if(!go(go,(1<<gn)-1,0,0)){++rej[4];return false;}}
  }
  ++passed;
  // Score = number of unrestricted outer table cells times log of palette size; use integral log scaled.
  int score=0;for(int u=0;u<4;++u)for(int w=0;w<4;++w)score+=(A[u]*A[w]+2*A[u]*Bu[w])*int(1000*log(max(1,Mv[F(u,w,t.mode)])));
  if(score>bestScore){bestScore=score;best.clear();best.insert(best.end(),B,B+16);best.insert(best.end(),A,A+4);}
  if(out)*out<<t.mode<<' '<<t.U<<' '<<t.V<<' '<<t.c<<' '<<t.d<<' '<<n<<' '<<m<<' '<<score<<' '<<([&](){ostringstream o;for(int x:B)o<<x<<' ';for(int x:A)o<<x<<' ';return o.str();})()<<'\n';
  return true;
 }
 void agen(int u,int rem){if(u==4){if(rem)return;for(int x=0;x<4;++x){S[x]=A[x]+Bu[x];if((t.U>>x&1)&&!S[x])return;}test();return;}if(!(t.U>>u&1)){A[u]=0;agen(u+1,rem);return;}int lower=Bu[u]?0:1;for(int a=lower;a<=rem;++a){A[u]=a;agen(u+1,rem-a);}A[u]=0;}
 void bgen(int i,int rem){if(i==(int)t.W.size()){if(rem)return;for(int v=0;v<4;++v)if((t.V>>v&1)&&(!Mv[v]||((t.c==t.d&&v==t.c)&&Mv[v]<2)))return;int z=0;for(int v=0;v<4;++v)for(int j=0;j<Mv[v];++j)label[z++]=v;cidx=-1;didx=-1;for(int c=0;c<m;++c){if(label[c]==t.c&&cidx<0)cidx=c;else if(label[c]==t.d&&didx<0)didx=c;}if(cidx<0||didx<0)return; // if d group before c, else-if still works
  for(int v=0;v<4;++v)if(Mv[v]>=2&&m>R)return;agen(0,N);return;}
  int x=t.W[i],v=x/4,u=x%4;for(int k=0;k<=rem;++k){B[x]=k;Bu[u]+=k;Mv[v]+=k;bgen(i+1,rem-k);Bu[u]-=k;Mv[v]-=k;}B[x]=0;}
 Search(T tt,int nn,int mm,ostream* os):t(tt),n(nn),m(mm),R((n-1)/2),N(n-m),out(os){}
};
int main(int argc,char**argv){int n=atoi(argv[1]);int mm=argc>2?atoi(argv[2]):0;int mode=argc>3?atoi(argv[3]):-1;ifstream f("templates.dat");T t;int k;ll all=0,p=0;ofstream out("surv-"+to_string(n)+"-"+to_string(mm)+"-"+to_string(mode)+".txt");int idx=0;while(f>>t.mode>>t.U>>t.V>>t.c>>t.d>>k){t.W.resize(k);for(int &x:t.W)f>>x;++idx;if(mode>=0&&t.mode!=mode)continue;for(int m=2;m<n&&m<=max(4,(n-1)/2);++m)if(!mm||m==mm){Search s(t,n,m,&out);s.bgen(0,m);all+=s.total;p+=s.passed;if(s.passed){cerr<<"T "<<idx<<" m "<<m<<" total "<<s.total<<" pass "<<s.passed<<" score "<<s.bestScore<<"\n";}}}cerr<<"TOTAL "<<all<<" PASS "<<p<<"\n";}
