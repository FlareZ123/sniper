/* Exact ternary (1,3,3,4) primitive rational families and degree-11 specializations.
   g++ -O3 -march=native -std=c++17 -fopenmp rank8_census.cpp -o rank8_census
   ./rank8_census [pair-orbit start] [pair-orbit end, exclusive]
   No external dependencies. Coefficients are stored in disjoint bitplanes.
*/
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using W=uint32_t; using U=uint64_t;
constexpr int Q=3; constexpr int P(int n){return n?3*P(n-1):1;}
constexpr W LOW=65535u;
W add(W a,W b){W a1=a&LOW,a2=a>>16,b1=b&LOW,b2=b>>16;W a0=~(a1|a2)&LOW,b0=~(b1|b2)&LOW;return ((a1&b0)|(a0&b1)|(a2&b2))|(((a2&b0)|(a0&b2)|(a1&b1))<<16);}
W neg(W a){return (a<<16)|(a>>16);} W sc(W a,int s){return s==0?0:s==1?a:neg(a);}
W sub(W a,W b){return add(a,neg(b));} W mon(int i){return 1u<<i;}
int at(W a,int i){return ((a>>i)&1)+2*((a>>(i+16))&1);} int deg(W a){W t=(a|a>>16)&LOW;return t?31-__builtin_clz(t):-1;}
W shift(W a,int i){return ((a&LOW)<<i&LOW)|((a>>16)<<i<<16);} W norm(W a){assert(a);return sc(a,at(a,deg(a)));}
W pack(int c){W z=0;for(int i=0;c;i++,c/=3){assert(i<16);if(c%3==1)z|=1u<<i;else if(c%3==2)z|=1u<<(16+i);}return z;}
int c8[65536];int code(W a){return c8[(a&255)|((a>>16&255)<<8)]+P(8)*c8[(a>>8&255)|((a>>24)<<8)];}
W mul(W a,W b){assert(!a||!b||deg(a)+deg(b)<16);W z=0;while(b){int i=deg(b),v=at(b,i);z=add(z,sc(shift(a,i),v));b^=sc(mon(i),v);}return z;}
W remp(W a,W b){int d=deg(b),c=at(b,d);assert(d>=0);while(a&&deg(a)>=d)a=sub(a,sc(shift(b,deg(a)-d),at(a,deg(a))*c%3));return a;}
W gcdp(W a,W b){while(b){W t=remp(a,b);a=b;b=t;}return norm(a);}
vector<W> basis(const vector<W>&a){W p[16]={};for(W x:a){for(int j=15;j>=0;j--)if(at(x,j)){int c=at(x,j);if(p[j])x=sub(x,sc(p[j],c));else{p[j]=sc(x,c);break;}}}for(int j=0;j<16;j++)if(p[j])for(int i=j+1;i<16;i++)if(at(p[i],j))p[i]=sub(p[i],sc(p[j],at(p[i],j)));vector<W> out;for(W x:p)if(x)out.push_back(x);return out;}
using Pair=array<W,2>;
vector<Pair> pencils(int d){vector<Pair> v;for(int i=0;i<d;i++)for(int x=0;x<P(i);x++)for(int y=0;y<P(d-1);y++){W a=mon(i)|pack(x),b=mon(d);int k=0,t=y;for(int j=0;j<d;j++)if(j!=i){b|=sc(mon(j),t%3);t/=3;k++;}assert(k==d-1&&!t);if(gcdp(a,b)==1)v.push_back({a,b});}assert(v.size()==(size_t)P(2*d-2));sort(v.begin(),v.end());return v;}
W powp(W a,int n){W z=1;while(n--)z=mul(z,a);return z;}
vector<array<int,4>> group;
W transf(W p,const array<int,4>&m,int d){W a=sc(mon(1),m[0])|sc(mon(0),m[1]),b=sc(mon(1),m[2])|sc(mon(0),m[3]),z=0;for(int i=0;i<=d;i++)if(at(p,i))z=add(z,sc(mul(powp(a,i),powp(b,d-i)),at(p,i)));return z;}
Pair transf(Pair p,const array<int,4>&m,int d){auto b=basis({transf(p[0],m,d),transf(p[1],m,d)});assert(b.size()==2&&deg(b[1])==d&&gcdp(b[0],b[1])==1);return {b[0],b[1]};}
void setup(){for(int a=0;a<256;a++)for(int b=0;b<256;b++)if(!(a&b)){int c=0;for(int i=0;i<8;i++)c+=(((a>>i)&1)+2*((b>>i)&1))*P(i);c8[a|(b<<8)]=c;}for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++){array<int,4> m={a,b,c,d};if((a*d-b*c)%3&&*find_if(m.begin(),m.end(),[](int x){return x;})==1)group.push_back(m);}assert(group.size()==24);}
// All zero-diagonal determinant tensors via diagonal conjugation on the support forest.
int M[4][4];int E[6][2]={{0,1},{0,2},{1,2},{0,3},{1,3},{2,3}};vector<array<int,2>> freev;vector<W> sig;vector<bool> sigSeen(P(11));int ms[11]={3,5,6,9,10,12,7,11,13,14,15};
int mod(int a){return (a%3+3)%3;}
int tri(int i,int j,int k){return mod(M[i][j]*M[j][k]*M[k][i]+M[i][k]*M[k][j]*M[j][i]);}
int cyc(int i,int j,int k){return M[0][i]*M[i][j]*M[j][k]*M[k][0];}
void emit(){int p[6];for(int i=0;i<6;i++)p[i]=M[E[i][0]][E[i][1]]*M[E[i][1]][E[i][0]]%3;int d=mod(p[0]*p[5]+p[1]*p[4]+p[2]*p[3]-cyc(1,2,3)-cyc(1,3,2)-cyc(2,1,3)-cyc(2,3,1)-cyc(3,1,2)-cyc(3,2,1));int s[11]={mod(-p[0]),mod(-p[1]),mod(-p[2]),mod(-p[3]),mod(-p[4]),mod(-p[5]),tri(0,1,2),tri(0,1,3),tri(0,2,3),tri(1,2,3),d};int c=0;W t=1;for(int i=0;i<11;i++){c+=s[i]*P(i);t|=sc(mon(ms[i]),s[i]);}if(!sigSeen[c])sigSeen[c]=true,sig.push_back(t);}
void vals(int k){if(k==(int)freev.size()){emit();return;}auto [i,j]=freev[k];for(int x=1;x<3;x++)M[i][j]=x,vals(k+1);}
W perm(W a,int s){for(int i=0;i<4;i++)if(s>>i&1){int k=1<<i;W mask=0;for(int j=0;j<16;j++)if(!(j&k))mask|=mon(j);mask|=mask<<16;a=((a&mask)<<k)|((a&~mask)>>k);}return a;}
W dia(W t,int i,int a){int k=1<<i;W mask=0;for(int j=0;j<16;j++)if(!(j&k))mask|=mon(j);mask|=mask<<16;return add(t,sc((t&mask)<<k,a));}
vector<uint8_t> realtab(P(16));
void realsetup(){for(int z=0;z<4096;z++){int parent[4]={0,1,2,3};auto get=[&](int i){while(i!=parent[i])i=parent[i];return i;};memset(M,0,sizeof(M));freev.clear();for(int e=0;e<6;e++){int s=z>>(2*e)&3,i=E[e][0],j=E[e][1];if(!s)continue;int x=get(i),y=get(j);bool tree=x!=y;if(tree)parent[x]=y;if(s&1){if(tree)M[i][j]=1;else freev.push_back({i,j});}if(s&2){if(tree&&!(s&1))M[j][i]=1;else freev.push_back({j,i});}}assert(freev.size()<=9);vals(0);}vector<uint8_t> chart(P(16));for(W t:sig)for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)chart[code(dia(dia(dia(dia(t,0,a),1,b),2,c),3,d))]=1;int n=0;
 #pragma omp parallel for reduction(+:n) schedule(static)
 for(int x=1;x<P(16);x++){W t=pack(x);int k=__builtin_ctz((t|t>>16)&LOW);W v=sc(perm(t,k),at(t,k));realtab[x]=chart[code(v)];n+=realtab[x];}
 cerr<<"signatures="<<sig.size()<<" chart="<<count(chart.begin(),chart.end(),1)<<" full real tensors="<<n<<"\n";
}
struct Map{W p[16]={},lift[16]={};vector<W> ker;int rank=0;void insert(W v,W t){while(v){int k=deg(v),a=at(v,k);if(!p[k]){p[k]=sc(v,a);lift[k]=sc(t,a);rank++;return;}v=sub(v,sc(p[k],a));t=sub(t,sc(lift[k],a));}ker.push_back(t);}W preimage(W v)const{W t=0;while(v){int k=deg(v),a=at(v,k);assert(p[k]);v=sub(v,sc(p[k],a));t=add(t,sc(lift[k],a));}return t;}};
Map productmap(const vector<Pair>&v){Map m;for(int s=0;s<(1<<(int)v.size());s++){W p=1;for(int i=0;i<(int)v.size();i++)p=mul(p,v[i][s>>i&1]);m.insert(p,mon(s));}return m;}
vector<W> span(const vector<W>&v){vector<W> z{0};for(W x:v){int n=z.size();z.resize(3*n);for(int i=0;i<n;i++)z[n+i]=add(z[i],x),z[2*n+i]=sub(z[i],x);}return z;}
bool good(const Map&m){for(W t:span(m.ker))if(t&&realtab[code(t)])return false;return true;}
struct Field{W f,rr[3];Field(W mod):f(mod){rr[0]=0;rr[1]=neg(mod);rr[2]=mod;}W mx(W a)const{return add(shift(a,1)&(((1u<<11)-1)|(((1u<<11)-1)<<16)),rr[at(a,10)]);}W mm(W a,W b)const{W z=0;for(int i=10;i>=0;i--)z=add(mx(z),sc(a,at(b,i)));return z;}W pow(W a,int n)const{W z=1;while(n){if(n&1)z=mm(z,a);a=mm(a,a);n>>=1;}return z;}};
// x^(3^11)=x and no F3 root are equivalent to irreducibility (11 prime).
bool irr(W f){for(int a=0;a<3;a++){int z=1;for(int i=10;i>=0;i--)z=(z*a+at(f,i))%3;if(!z)return false;}return Field(f).pow(mon(1),P(11))==mon(1);}
struct Orb{Pair b,c;int weight;};
vector<Orb> orbits(vector<Pair>&v){set<array<Pair,2>> seen;vector<Orb> out;int num=0;Pair A={1,2};for(int i=0;i<(int)v.size();i++)for(int j=i+1;j<(int)v.size();j++){array<Pair,2> p={v[i],v[j]};if(seen.count(p))continue;set<array<Pair,2>> o;for(auto m:group){array<Pair,2> s={transf(p[0],m,3),transf(p[1],m,3)};sort(s.begin(),s.end());o.insert(s);}for(auto s:o)assert(seen.insert(s).second);if(productmap({A,p[0],p[1]}).rank==8){out.push_back({p[0],p[1],(int)o.size()});num+=o.size();}}assert(seen.size()==v.size()*(v.size()-1)/2);cerr<<"B,C unordered pair orbits rank8="<<out.size()<<" weighted="<<num<<" all="<<seen.size()<<"\n";return out;}
int main(int argc,char**argv){setup();realsetup();auto c3=pencils(3),c4=pencils(4);auto o=orbits(c3);vector<int> fs;for(int f=0;f<P(11);f++)if(irr(pack(f)))fs.push_back(f);assert(fs.size()==(P(11)-3)/11);cerr<<"irreducibles="<<fs.size()<<"\n";int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):o.size();assert(0<=lo&&lo<=hi&&hi<=(int)o.size());atomic<U> fam(0),goodfam(0),positives(0),total(0),tripall(0);double st=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(int k=lo;k<hi;k++){auto [b,c,w]=o[k];int nf=0,np=0,nt=0;for(Pair d:c4){fam++;auto m=productmap({{1,2},b,c,d});assert(m.rank==12&&m.ker.size()==4);if(!good(m))continue;goodfam++;nf++;bool all3=productmap({{1,2},b,d}).rank==8&&productmap({{1,2},c,d}).rank==8&&productmap({b,c,d}).rank==8;auto ks=span(m.ker);W l[12];for(int i=0;i<12;i++)l[i]=m.preimage(mon(i));vector<W> low=span(vector<W>(l,l+6)),high=span(vector<W>(l+6,l+11));for(W& x:high)x=add(x,l[11]);for(int f:fs){W t=add(low[f%P(6)],high[f/P(6)]);bool ok=true;for(W z:ks)if(realtab[code(add(t,z))]){ok=false;break;}if(!ok)continue;positives++;np++;if(all3)tripall++,nt++;
 #pragma omp critical
 {cout<<"WIN "<<k<<" "<<code(b[0])<<" "<<code(b[1])<<" "<<code(c[0])<<" "<<code(c[1])<<" "<<code(d[0])<<" "<<code(d[1])<<" "<<f<<" "<<all3<<"\n";}}
 }
 total++;
 #pragma omp critical
 {cerr<<"ORBIT "<<k<<" weight="<<w<<" good="<<nf<<" positive="<<np<<" all3="<<nt<<" done="<<total<<" seconds="<<omp_get_wtime()-st<<"\n";}}
 cerr<<"DONE interval="<<lo<<":"<<hi<<" families="<<fam<<" rationalgood="<<goodfam<<" positives="<<positives<<" all3="<<tripall<<" seconds="<<omp_get_wtime()-st<<"\n";
}
