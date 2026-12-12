// Centered quintic tensor list recovery from complete direction profiles.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <vector>
#include <map>
#include <numeric>
using namespace std;
constexpr int Q=17,K=5,ND=18,SZ=83521,S4=1419857;
using U=uint64_t;using Coeff=array<int,4>;using Root=array<int,K>;using Eval=array<uint8_t,ND>;
int inv[Q],pw[Q][8],bin[8][8];
int mod(int x){x%=Q;return x<0?x+Q:x;}
int code(Coeff e){int z=0;for(int x:e)z=Q*z+x;return z;}
Coeff decode(int z){Coeff e;for(int i=3;i>=0;i--){e[i]=z%Q;z/=Q;}return e;}
Coeff es(Root a){array<int,6>e={1};for(int u:a)for(int j=K;j>0;j--)e[j]=mod(e[j]+u*e[j-1]);assert(e[1]==0);return {e[2],e[3],e[4],e[5]};}
int val(const vector<int>&c,int m){if(m==Q)return c.back();int z=0;for(int j=(int)c.size()-1;j>=0;j--)z=mod(z*m+c[j]);return z;}
int val4(const array<int,4>&c,int m){if(m==Q)return c[3];return mod(c[0]+c[1]*pw[m][1]+c[2]*pw[m][2]+c[3]*pw[m][3]);}
int det(int x,int y){return x==Q?(y==Q?0:1):y==Q?16:mod(x-y);}
int index4(const array<int,5>&e){int z=0;for(int x:e)z=17*z+x;return z;}
array<int,5> decode4(int z){array<int,5>e;for(int i=4;i>=0;i--)e[i]=z%Q;z/=Q;}return e;}
int index3(const array<int,4>&e){int z=0;for(int x:e)z=17*z+x;return z;}
array<int,4> decode3(int z){array<int,4>e;for(int i=3;i>=0;i--){e[i]=z%Q;z/=Q;}return e;}
vector<Root> roots;int lookup[SZ],fullsq[SZ],nsmin[SZ],nsmax[SZ];uint32_t all5[Q][Q][Q],split5[Q][Q][Q],split4[Q][Q];
vector<Eval> eval4;vector<uint8_t> seen4(S4);
U total3=0,raw4=0,vis4=0,pass4=0,vis5=0,pass5=0,splitpass=0,pairpass=0,nonsplit=0;map<pair<int,int>,U> dist;
vector<array<int,5>> cover;vector<array<array<array<int,5>,Q>,5>> coverbasis;
Eval e2,e3;uint32_t dom4[ND],dom5[ND];array<int,6>nodes5;int basis5[6][ND];
bool pairbound(const array<int,ND>&a){bool dp[19][1981]={};dp[0][0]=true;int hi=0,nd=0;
 for(int c:a){bool nx[19][1981]={};for(int f=0;f<=nd;f++)for(int s=0;s<=hi;s++)if(dp[f][s]){if(fullsq[c])nx[f+1][s+fullsq[c]]=true;if(nsmax[c])for(int j=nsmin[c];j<=nsmax[c];j+=2)nx[f][s+j]=true;}nd++;hi+=max(fullsq[c],nsmax[c]);assert(hi<1981);for(int f=0;f<=nd;f++)for(int s=0;s<=hi;s++)dp[f][s]=nx[f][s];}
 return dp[10][858]||dp[11][858]||dp[12][858];}
bool factors(const array<int,ND>&a,const vector<int>&ds){int x=ds[0],y=ds[1];auto r=roots[lookup[a[x]]],s=roots[lookup[a[y]]];do{Root u,v;for(int i=0;i<K;i++){if(y==Q){v[i]=s[i];u[i]=mod(r[i]-x*v[i]);}else if(x==Q){v[i]=r[i];u[i]=mod(s[i]-y*v[i]);}else{v[i]=mod((s[i]-r[i])*inv[mod(y-x)]);u[i]=mod(r[i]-x*v[i]);}}bool ok=true;for(int m=0;m<ND&&ok;m++){Root t;for(int i=0;i<K;i++)t[i]=m==Q?v[i]:mod(u[i]+m*v[i]);ok=code(es(t))==a[m];}if(ok)return true;}while(next_permutation(s.begin(),s.end()));return false;}
void check5(const Eval&e4,const Eval&e5){vis5++;array<int,ND>a;vector<int>ds;int nf=0;for(int m=0;m<ND;m++){int z=e5[m];if(!(dom5[m]>>z&1))return;int c=code({e2[m],e3[m],e4[m],z});a[m]=c;if(lookup[c]>=0)ds.push_back(m);nf+=nsmax[c]>0;}pass5++;if(ds.size()<10||nf<6)return;splitpass++;dist[{(int)ds.size(),nf}]++;if(!pairbound(a))return;pairpass++;if(factors(a,ds))return;nonsplit++;printf("NONSPLIT dirs %zu nonfull %d",ds.size(),nf);for(int c:a)printf(" %d",c);puts("");fflush(stdout);}
void interp5(int d,const Eval&e4,const Eval&e5){if(d==6){check5(e4,e5);return;}uint32_t b=dom5[nodes5[d]];while(b){int v=__builtin_ctz(b);b&=b-1;Eval z=e5;for(int j=0;j<ND;j++)z[j]=mod(z[j]+v*basis5[d][j]);interp5(d+1,e4,z);}}
void check4(int c){raw4++;if(seen4[c])return;seen4[c]=1;vis4++;const Eval&e4=eval4[c];int poss=0;
 for(int m=0;m<ND;m++){poss+=bool(dom4[m]>>e4[m]&1);if(poss+17-m<10)return;}if(poss<10)return;
 for(int m=0;m<ND;m++){dom5[m]=all5[e2[m]][e3[m]][e4[m]];if(!dom5[m])return;}pass4++;
 array<int,ND>order;for(int m=0;m<ND;m++)order[m]=m;sort(order.begin(),order.end(),[](int a,int b){return __builtin_popcount(dom5[a])<__builtin_popcount(dom5[b]);});for(int k=0;k<6;k++)nodes5[k]=order[k];
 for(int k=0;k<6;k++){int a=nodes5[k];for(int m=0;m<ND;m++){int z=1;for(int h=0;h<6;h++)if(h!=k){int b=nodes5[h];z=mod(z*det(m,b)*inv[det(a,b)]);}basis5[k][m]=z;}}
 Eval zero={};interp5(0,e4,zero);
}
void interp4(int k,int d,const array<int,5>&e){if(d==5){check4(index4(e));return;}int m=cover[k][d];uint32_t b=dom4[m];while(b){int v=__builtin_ctz(b);b&=b-1;array<int,5>z;for(int j=0;j<5;j++){int t=e[j]+coverbasis[k][d][v][j];z[j]=t>=17?t-17:t;}interp4(k,d+1,z);}}
vector<array<int,5>> makecover(){
 vector<int> tens,fives;for(int m=0;m<(1<<ND);m++){int c=__builtin_popcount((unsigned)m);if(c==10)tens.push_back(m);if(c==5)fives.push_back(m);}vector<int> fiveid(1<<ND,-1);for(int i=0;i<(int)fives.size();i++)fiveid[fives[i]]=i;
 vector<vector<int>>sup(fives.size());for(int i=0;i<(int)tens.size();i++){int m=tens[i];for(int s=m;s;s=(s-1)&m)if(__builtin_popcount((unsigned)s)==5)sup[fiveid[s]].push_back(i);}
 vector<char>done(tens.size());int remain=tens.size();vector<array<int,5>>out;
 while(remain){int i=find(done.begin(),done.end(),0)-done.begin(),m=tens[i];int best=-1,bscore=-1;for(int s=m;s;s=(s-1)&m)if(__builtin_popcount((unsigned)s)==5){int j=fiveid[s],z=0;for(int h:sup[j])z+=!done[h];if(z>bscore){bscore=z;best=j;}}assert(best>=0&&bscore>0);for(int j:sup[best])if(!done[j]){done[j]=1;remain--;}array<int,5>a;int z=0;for(int j=0;j<ND;j++)if(fives[best]>>j&1)a[z++]=j;assert(z==5);out.push_back(a);}
 for(int m:tens){bool ok=false;for(auto a:out){int s=0;for(int j:a)s|=1<<j;if((m&s)==s){ok=true;break;}}assert(ok);}return out;
}
using Mat=array<array<int,4>,4>;
vector<Mat> stabilizer(const vector<int>&f){vector<Mat>G;
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int c=0;c<Q;c++)for(int d=0;d<Q;d++){if(!mod(a*d-b*c))continue;
  vector<int>g={mod(f[0]*a*a+f[1]*a*c+f[2]*c*c),mod(2*f[0]*a*b+f[1]*(a*d+b*c)+2*f[2]*c*d),mod(f[0]*b*b+f[1]*b*d+f[2]*d*d)};if(g!=f)continue;Mat m={};
  for(int j=0;j<=3;j++)for(int h=0;h<=3-j;h++)for(int k=0;k<=j;k++){int z=mod(bin[3-j][h]*bin[j][k]*pw[a][3-j-h]*pw[b][h]*pw[c][j-k]*pw[d][k]);m[h+k][j]=mod(m[h+k][j]+z);}G.push_back(m);
 }return G;}
vector<int> cubics(const vector<int>&f){auto G=stabilizer(f);vector<char>seen(SZ);vector<int>out;for(int i=0;i<SZ;i++)if(!seen[i]){out.push_back(i);auto p=decode3(i);for(const auto&m:G){array<int,4>z;for(int j=0;j<4;j++){int t=0;for(int k=0;k<4;k++)t+=m[j][k]*p[k];z[j]=mod(t);}seen[index3(z)]=1;}}fprintf(stderr,"stabilizer %zu cubic reps %zu\n",G.size(),out.size());return out;}
int main(int argc,char**argv){for(int a=1;a<Q;a++)for(int b=1;b<Q;b++)if(a*b%Q==1)inv[a]=b;for(int a=0;a<Q;a++){pw[a][0]=1;for(int j=1;j<=7;j++)pw[a][j]=mod(pw[a][j-1]*a);}for(int i=0;i<=7;i++){bin[i][0]=bin[i][i]=1;for(int j=1;j<i;j++)bin[i][j]=(bin[i-1][j-1]+bin[i-1][j])%Q;}
 fill(lookup,lookup+SZ,-1);fill(nsmin,nsmin+SZ,1000000);
 for(int a=0;a<Q;a++)for(int b=a;b<Q;b++)for(int c=b;c<Q;c++)for(int d=c;d<Q;d++){int e=mod(-a-b-c-d);if(e<d)continue;Root u={a,b,c,d,e};int z=code(es(u));lookup[z]=roots.size();roots.push_back(u);int counts[Q];fill(counts,counts+Q,1);for(int v:u)counts[v]++;for(int v:counts)fullsq[z]+=v*v;}
 const char*path=argc>1?argv[1]:"k5.out";FILE*f=fopen(path,"r");assert(f);int c,mn,mx,z0,z1;unsigned long long n;int rows=0;while(fscanf(f," P %d %d %d %d %d %llu",&c,&mn,&mx,&z0,&z1,&n)==6){rows++;Coeff e=decode(c);for(int a=1;a<Q;a++){Coeff s;for(int j=0;j<4;j++)s[j]=mod(e[j]*pw[a][j+2]);int z=code(s);nsmin[z]=min(nsmin[z],mn);nsmax[z]=max(nsmax[z],mx);}}fclose(f);assert(rows==694&&roots.size()==1197);
 for(int z=0;z<SZ;z++){auto e=decode(z);if(fullsq[z]||nsmax[z])all5[e[0]][e[1]][e[2]]|=1u<<e[3];if(fullsq[z]){split5[e[0]][e[1]][e[2]]|=1u<<e[3];split4[e[0]][e[1]]|=1u<<e[2];}}
 cover=makecover();fprintf(stderr,"cover %zu\n",cover.size());coverbasis.resize(cover.size());
 for(int k=0;k<(int)cover.size();k++)for(int j=0;j<5;j++){int a=cover[k][j];array<int,5>p={1};int d=0;for(int h=0;h<5;h++)if(h!=j){int b=cover[k][h];int x=b==Q?16:mod(-b),y=b==Q?0:1;int t=inv[det(a,b)];x=mod(x*t);y=mod(y*t);array<int,5>z={};for(int i=0;i<=d;i++){z[i]=mod(z[i]+x*p[i]);z[i+1]=mod(z[i+1]+y*p[i]);}p=z;d++;}for(int v=0;v<Q;v++)for(int i=0;i<5;i++)coverbasis[k][j][v][i]=mod(p[i]*v);}
 eval4.resize(S4);for(int i=0;i<S4;i++){auto p=decode4(i);for(int m=0;m<ND;m++){int z=m==Q?p[4]:mod(p[0]+p[1]*pw[m][1]+p[2]*pw[m][2]+p[3]*pw[m][3]+p[4]*pw[m][4]);eval4[i][m]=z;}}
 vector<vector<int>> E2={{0,0,0},{1,0,0},{3,0,0},{0,1,0},{1,0,14}};int r0=argc>2?atoi(argv[2]):0,r1=argc>3?atoi(argv[3]):5,s0=argc>4?atoi(argv[4]):0,s1=argc>5?atoi(argv[5]):1000000;
 for(int r=r0;r<r1;r++){auto E3=cubics(E2[r]);for(int m=0;m<ND;m++)e2[m]=val(E2[r],m);for(int i=s0;i<min(s1,(int)E3.size());i++){total3++;auto p=decode3(E3[i]);for(int m=0;m<ND;m++){e3[m]=val4(p,m);dom4[m]=split4[e2[m]][e3[m]];}fill(seen4.begin(),seen4.end(),0);array<int,5>zero={};for(int k=0;k<(int)cover.size();k++)interp4(k,0,zero);
  if(i%50==0)fprintf(stderr,"REP %d %d/%zu raw4 %llu vis4 %llu pass4 %llu vis5 %llu pass5 %llu splitpass %llu pair %llu nonsplit %llu\n",r,i,E3.size(),(unsigned long long)raw4,(unsigned long long)vis4,(unsigned long long)pass4,(unsigned long long)vis5,(unsigned long long)pass5,(unsigned long long)splitpass,(unsigned long long)pairpass,(unsigned long long)nonsplit);
 }}fprintf(stderr,"DONE reps %llu raw4 %llu vis4 %llu pass4 %llu vis5 %llu pass5 %llu splitpass %llu pair %llu nonsplit %llu\n",(unsigned long long)total3,(unsigned long long)raw4,(unsigned long long)vis4,(unsigned long long)pass4,(unsigned long long)vis5,(unsigned long long)pass5,(unsigned long long)splitpass,(unsigned long long)pairpass,(unsigned long long)nonsplit);for(auto [k,v]:dist)fprintf(stderr,"dist %d/%d %llu\n",k.first,k.second,(unsigned long long)v);
}
