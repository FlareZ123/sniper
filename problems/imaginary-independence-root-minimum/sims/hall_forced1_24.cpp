#define main dag24_main
#include "hall_dag24_forcedcore.cpp"
#undef main
// Exactly one forced row and singleton free SCCs. The forced row is a source,
// and its nonmatched missing columns are the only nonzero unmatched columns.
// A parent DAG on q-1 pairs and a nonempty prefix of p unused columns suffice.
struct Forced1 {
 int q,n,h,p,childq;D d;int dn[128]{};vector<V> target;int cnt;
 Forced1(D d0,int cq):q(cq-1),n(1<<q),h(11-cq),p(12-cq),childq(cq),d(d0),target(n*p),cnt(n*p){
  for(int i=0;i<q;i++)d[i]|=1<<i;
  for(int S=1;S<n;S++){int b=S&-S;dn[S]=dn[S^b]|d[__builtin_ctz(b)];}
  D tr{};for(int i=0;i<q;i++)for(int j=0;j<q;j++)if(d[i]>>j&1)tr[j]|=1<<i;
  int tdn[128]{};for(int S=1;S<n;S++){int b=S&-S;tdn[S]=tdn[S^b]|tr[__builtin_ctz(b)];}
  V full{};for(int S=0;S<n;S++)full=plusv(full,T[sz[S]][11-sz[dn[S]]]);full=plusv(full,mulx(full));
  for(int j=1;j<=p;j++){vector<V> B(n);for(int S=0;S<n;S++)B[S]=T[sz[S]][q-sz[tdn[S]]+p-j];for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++)B[s+b]=plusv(B[s+b],B[s]);for(int S=0;S<n;S++){V v=plusv(full,mulx(B[S]));for(auto&x:v)x=-x;target[(j-1)*n+S]=v;}}
 }
 V choose(const vector<int>&live)const{V v{};for(int j=0;j<cnt;j++)if(live[j])v=plusv(v,target[j]);return direction(v,(sqrt(5.)-1)/2);}
 D extend(int j,int S)const{D e=d;e[q]=(1<<q)|((n-1)^S)|(((1<<j)-1)<<(q+1));return e;}
 void bound(vector<int>&live,const vector<Profile>&P,V L,const vector<int>&G,I&gap)const{
  int l=G.size();vector<int>stride(l),radix(l);int Uc=1;for(int j=0;j<l;j++){stride[j]=Uc;radix[j]=sz[G[j]]+1;Uc*=radix[j];}int N=Uc*n,block=stride.back()*n;assert(G.back()==(((1<<11)-1)^(n-1)));
  int box[6][16][13][13]{};for(int t=1;t<=h+1;t++)for(int s=0;s<=q;s++)for(int a=0;a<=11;a++){int mx=BAD;for(int b=a;b<=11;b++){if(s+t+b<=12){I v=dot(L,T[s+t][b]);assert(v>BAD&&v<1000000000);mx=max(mx,int(v));}box[t][s][a][b]=mx;}}
  for(int t=1;t<=h+1;t++){I all=0;for(int S=0;S<n;S++){I m=0;for(int k=0;k+sz[S]+t<=12;k++)m=max(m,abs(dot(L,T[sz[S]+t][k])));all+=m;}assert(3*all<INT32_MAX&&3*all<-I(BAD));}
  int ds[12][128];for(int j=0;j<l;j++)for(int S=0;S<n;S++)ds[j][S]=sz[G[j]&dn[S]];
  vector<int> Vv[6],H[6];for(int t=1;t<=h+1;t++)Vv[t].assign(N,BAD);
  for(int u=0;u<Uc;u++){int lo[128]{},hi[128]{};for(int j=0;j<l;j++){int c=u/stride[j]%radix[j];for(int S=0;S<n;S++){lo[S]+=max(0,c-ds[j][S]);hi[S]+=min(c,radix[j]-1-ds[j][S]);}}int g[128];unsigned char bad[128];for(int t=1;t<=h+1;t++){for(int S=0;S<n;S++){int k=min(hi[S],12-t-sz[S]);bool b=lo[S]>k;bad[S]=b;g[S]=b?0:box[t][sz[S]][lo[S]][k];}for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++){g[s+b]+=g[s];bad[s+b]|=bad[s];}for(int A=0;A<n;A++)if(!bad[A])Vv[t][u*n+A]=g[A];}}
  // The added Q vertex deletes an arbitrary subset of matched K columns.
  // Its nonmatched deletions have fixed cardinality j. Retain the zero count.
  for(int t=2;t<=h+1;t++){H[t]=Vv[t];for(int j=0;j<l-1;j++)for(int u=0;u<Uc;u++)if(u/stride[j]%radix[j])for(int A=0;A<n;A++)H[t][u*n+A]=max(H[t][u*n+A],H[t][(u-stride[j])*n+A]);}
  for(int j=1;j<=p;j++){int pm=0;for(int S=0;S<n;S++)pm|=live[(j-1)*n+S];if(!pm)continue;vector<int> W[5];int M[5];for(int t=1;t<=h;t++){W[t].assign(N,BAD);M[t]=BAD;for(int x=0;x<N;x++){int A=x%n,z0=x/block,rem=x%block;if(sz[A]+t>childq||Vv[t][x]==BAD)continue;int a=Vv[t][x],k=max(0,Vv[t+1][x]),b=0;if(sz[A]+t+1<=childq)for(int z=max(0,z0-j);z<=min(z0,p-j);z++)b=max(b,H[t+1][z*block+rem]);int v=a+k+b;W[t][x]=v;M[t]=max(M[t],v);}}
   auto remove=[&](int i,I b){for(int S=0;S<n;S++){int x=(j-1)*n+S;if(live[x]>>i&1){I g=12*dot(L,target[x])-b;if(g>0){live[x]^=1<<i;gap=min(gap,g);}}}};
   for(int i=0;i<(int)P.size();i++)if(pm>>i&1){I b=0;for(int t=1;t<=h;t++)b+=12*I(P[i].cnt[t])*M[t];remove(i,b);}pm=0;for(int S=0;S<n;S++)pm|=live[(j-1)*n+S];if(!pm)continue;
   for(int t=2;t<=h;t++){auto&F=W[t];for(int u=0;u<Uc;u++)for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++)F[u*n+s+b]=max(F[u*n+s+b],F[u*n+s]);for(int a=0;a<l;a++)for(int u=0;u<Uc;u++)if(u/stride[a]%radix[a])for(int A=0;A<n;A++)F[u*n+A]=max(F[u*n+A],F[(u-stride[a])*n+A]);}
   for(int i=0;i<(int)P.size();i++)if(pm>>i&1){I b=0;for(int z=0;z<h;){int k=z+1;while(k<h&&P[i].c[z]==P[i].c[k])k++;auto c=P[i].c[z];I m=INT64_MIN;for(int x=0;x<N;x++)if(W[1][x]!=BAD){I v=12*I(W[1][x]);for(int t=2;t<=h;t++)if(c[t]){assert(W[t][x]!=BAD);v+=I(12/t)*c[t]*W[t][x];}m=max(m,v);}b+=(k-z)*m;z=k;}remove(i,b);}
  }
 }
 vector<int> test(const vector<Profile>&P,I&gap)const{vector<int>live(cnt,(1<<P.size())-1);auto G=partitions(d,q,11);for(int j=3;j<=q;j++){bound(live,P,choose(live),G[j],gap);if(count_if(live.begin(),live.end(),[](int m){return m!=0;})<=2)break;}return live;}
};
// Individual test with nonzero and zero unmatched groups distinguished.
int forcedtest(Base&X,int j,int mask,const vector<Profile>&P,I&gap,const vector<Conditional>&C){auto G=partitions(X.d,X.q,12);V L=direction(X.target,(sqrt(5.)-1)/2),L2=direction(X.target,(sqrt(5.)+1)/2);int bad=((1<<j)-1)<<X.q;for(int k=3;k<=X.q&&mask;k++){auto g=G[k];int all=g.back();g.pop_back();g.push_back(bad);if(all^bad)g.push_back(all^bad);mask=X.bound(mask,P,L,g,gap);}if(!mask)return 0;auto g=G[X.q];int all=g.back();g.pop_back();g.push_back(bad);if(all^bad)g.push_back(all^bad);auto Cp=(all^bad)?&C:nullptr;if(Cp)mask=X.bound(mask,P,L,g,gap,true,Cp);if(mask)mask=X.bound(mask,P,L2,g,gap,true,Cp);for(int a:{-2,-1,1,2})if(mask){V v{};for(int i=0;i<4;i++)v[i]=2*L[i]+a*L2[i];mask=X.bound(mask,P,v,g,gap,true,Cp);}if(mask){for(double r:{(sqrt(5.)+1)/2,(sqrt(5.)-1)/2}){double theta=atan2(double(X.target[1])*r-double(X.target[3])*r*r*r,double(X.target[0])-double(X.target[2])*r*r);for(int z=1;z<=16&&mask;z++)for(int s:{-1,1})if(mask){double t=theta+s*acos(-1.)*z/32;V v={I(round(1000*cos(t))),I(round(1000*sin(t)*r)),I(round(-1000*cos(t)*r*r)),I(round(-1000*sin(t)*r*r*r))};if(dot(v,X.target)>0)mask=X.bound(mask,P,v,g,gap,true,Cp);}}}return mask;}
int main(int argc,char**argv){init();assert(argc>=5);int q=atoi(argv[1]);assert(q==7||q==8);ifstream f(argv[2],ios::binary);assert(f);int lo=atoi(argv[3]),hi=atoi(argv[4]);int sample=argc>=6?atoi(argv[5]):0;f.seekg((long long)lo*sizeof(U));auto P=profiles(11-q);vector<vector<Conditional>> C(13-q);for(int j=1;j<=12-q;j++)for(auto&p:P)C[j].push_back(conditioned(p,12-q-j,11-q));I gap=INT64_MAX,total=0,uniform=0,indiv=0;vector<I>open(P.size());for(int i=lo;i<hi;i++){U k;f.read((char*)&k,sizeof(k));assert(f);Forced1 X(decode(k,q-1),q);auto live=X.test(P,gap);total+=X.cnt;for(int z=0;z<X.cnt;z++){int m=live[z];if(!m){uniform++;continue;}indiv++;if(sample)continue;int j=z/X.n+1,S=z%X.n;D e=X.extend(j,S);Base B(e,q);assert(B.target==X.target[z]);m=forcedtest(B,j,m,P,gap,C[j]);if(m){for(int a=0;a<(int)P.size();a++)if(m>>a&1)open[a]++;cout<<"OPEN "<<i<<" "<<j<<" "<<S<<" "<<m<<endl;}}if((i-lo+1)%10==0)cerr<<"PROGRESS "<<i+1<<" uniform="<<uniform<<" individual="<<indiv<<"\n";}assert(total==uniform+indiv);cout<<"FORCED1 DONE "<<q<<" "<<lo<<" "<<hi<<" total="<<total<<" uniform="<<uniform<<" individual="<<indiv<<" min="<<gap<<" open";for(I x:open)cout<<" "<<x;cout<<endl;}
