// Independent deletion-polynomial domains, using symmetric multilinear
// coefficients rather than the author's monomial finite-difference rows.
#define main contraction_main
#include "ContractionOneDouble79.cpp"
#undef main
#include <map>
#include <fstream>
#include <bitset>
using Tuple=array<int,12>;using Bits=bitset<625>;using Poly=Lin<46>;using Eq=Poly::R;
array<Vec,625> vs;int ad[625][625],neg[625],mu[5][625],lineid[625];
int qidx[4][4][4][4];vector<array<int,4>> quads;
array<Eq,625> evaluations;vector<vector<int>> classes;
int pop(int x){return __builtin_popcount((unsigned)x);}
void sym4(Eq&r,Vec a,Vec b,Vec c,Vec d,int mul=1){for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)if(c[k])for(int l=0;l<4;l++)if(d[l]){int t=11+qidx[i][j][k][l];r[t]=f(r[t]+mul*a[i]*b[j]*c[k]*d[l]);}}
void prep(){init();initm();for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++)for(int l=k;l<4;l++){array<int,4>q{i,j,k,l};int t=quads.size();quads.push_back(q);do{qidx[q[0]][q[1]][q[2]][q[3]]=t;}while(next_permutation(q.begin(),q.end()));}assert(quads.size()==35);
 for(int x=0;x<625;x++)vs[x]=dec(x);
 for(int x=0;x<625;x++){for(int k=0;k<5;k++)mu[k][x]=enc(timesv(vs[x],k));neg[x]=mu[4][x];if(x){for(int c:vs[x])if(c){lineid[x]=mu[inv[c]][x];break;}}for(int y=0;y<625;y++)ad[x][y]=enc(plusv(vs[x],vs[y]));Eq r{};r[0]=1;for(int i=0;i<4;i++)for(int j=0;j<4;j++){int t=1+pidx[i][j];r[t]=f(r[t]+vs[x][i]*vs[x][j]);}sym4(r,vs[x],vs[x],vs[x],vs[x]);evaluations[x]=r;}
 vector<int> dual;for(int w=0;w<16;w++){int d=0;for(int g=0;g<12;g++)if(pop(w&(g+4))&1)d|=1<<g;dual.push_back(d);}map<int,vector<int>> by;for(int m=0;m<4096;m++)if(pop(m)==3){int key=4096;for(int d:dual)key=min(key,m^d);by[key].push_back(m);}for(auto&[k,v]:by)classes.push_back(v);assert(classes.size()==116);
 // Independent exact verification of all avoiding quartet classes in the
 // 13-column binary code with an additional copy of type g.
 for(int g=0;g<12;g++){int n=0;for(auto&cl:classes){bool avoid=true;for(int m:cl)if((m>>g)&1)avoid=false;if(!avoid)continue;++n;set<int> actual,want;for(int m:cl)want.insert(m|(1<<g));int m=cl[0]|(1<<g);for(int d:dual){int extra=((d>>g)&1)<<12;int r=m^d^extra;assert(pop(r)>=4);if(pop(r)==4)actual.insert(r);}assert(actual==want);}assert(n==61);}
}
struct Data{Tuple y;array<vector<int>,12> endpoints;int S=0;Bits F;vector<int>D;array<int,625> types{};uint64_t interp=0,test=0,typepass=0;};
Data domains(Tuple y,const array<vector<int>,12>&endpoints){Data d{};d.y=y;d.endpoints=endpoints;for(int v:y)d.S=ad[d.S][neg[v]];vector<pair<int,int>> vals;for(int m:masks){int z=0;for(int i=0;i<12;i++)if((m>>i)&1)z=ad[z][neg[y[i]]];if(m&&m!=4095)d.F[z]=true;vals.push_back({z,m==0});}assert(d.S&&!d.F[0]&&!d.F[d.S]);
 array<Poly,12> extras;for(int g=0;g<12;g++)for(auto&cl:classes){bool avoid=true;for(int m:cl)if((m>>g)&1)avoid=false;if(!avoid)continue;Eq row{};for(int m:cl){array<int,3>t{};int j=0;for(int i=0;i<12;i++)if((m>>i)&1)t[j++]=i;assert(j==3);sym4(row,vs[y[g]],vs[y[t[0]]],vs[y[t[1]]],vs[y[t[2]]]);}row[46]=2;extras[g].add(row);}
 array<int,625> poss{};for(int a=1;a<625;a++)poss[a]=15;for(int g=4;g<12;g++)for(int x:endpoints[g])for(int z:endpoints[g])if(ad[x][z])poss[ad[x][z]]|=1<<g;
 for(int a=1;a<625;a++){if(!poss[a]||a==d.S||d.F[a]||d.F[ad[d.S][neg[a]]])continue;int h=mu[3][ad[a][neg[d.S]]];array<int,625> rhs;rhs.fill(-1);bool ok=true;for(auto[z,r]:vals){int x=ad[z][h];if(rhs[x]>=0&&rhs[x]!=r){ok=false;break;}rhs[x]=r;}if(!ok)continue;Poly L;for(int x=0;x<625;x++)if(rhs[x]>=0){Eq r=evaluations[x];r[46]=rhs[x];if(!L.add(r))break;}if(!L.ok)continue;++d.interp;
 for(int g=0;g<12;g++)if((poss[a]>>g)&1&&extras[g].ok){++d.test;Poly K=L;for(int i=0;i<46;i++)if(extras[g].p[i][i]&&!K.add(extras[g].p[i]))break;if(K.ok){d.types[a]|=1<<g;++d.typepass;}}
 if(d.types[a])d.D.push_back(a);
 }return d;
}
int main(int argc,char**argv){assert(argc>=2);prep();ifstream in(argv[1]);assert(in);int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):256;Tuple y{};int caseid=0;uint64_t nt=0,ni=0,nts=0,np=0;map<int,int> hist;while(in>>y[0]){for(int g=1;g<12;g++)in>>y[g];array<vector<int>,12>ep;for(int g=4;g<12;g++){int n;in>>n;assert(n>0&&n<=625);for(int j=0;j<n;j++){int x;in>>x;ep[g].push_back(x);}}assert(in);if(caseid>=end)break;if(caseid<start){++caseid;continue;}Data d=domains(y,ep);++hist[d.D.size()];nt+=d.D.size();ni+=d.interp;nts+=d.test;np+=d.typepass;
  cout<<caseid<<" "<<d.S<<" "<<d.F.count();for(int x=0;x<625;x++)if(d.F[x])cout<<" "<<x;cout<<" "<<d.D.size();for(int x:d.D)cout<<" "<<x<<" "<<d.types[x];cout<<"\n";++caseid;}
 cerr<<"cases "<<caseid-start<<" domain "<<nt<<" interp "<<ni<<" tests "<<nts<<" typepass "<<np;for(auto[k,n]:hist)cerr<<" hist "<<k<<":"<<n;cerr<<"\n";return 0;
}
