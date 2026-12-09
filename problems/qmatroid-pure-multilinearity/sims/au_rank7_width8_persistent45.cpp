#define A45_NO_GENERAL_MAIN
#include "au_rank7_width8_all_geometry45.cpp"
// Exact certificates for the persistent-plane obstruction.  No h or K variables.
struct Record{int align,index,id,type;M A,B;array<int,4> F,J;};
vector<Record> readMaps(string name){ifstream f(name);assert(f);string s;vector<Record> rs;while(f>>s){assert(s=="MAP");Record r;int A,B;f>>r.align>>r.index>>r.id>>r.type>>A>>B;r.A=A;r.B=B;for(int&x:r.F)f>>x;for(int&x:r.J)f>>x;assert(f);rs.push_back(r);}return rs;}
int coeff(int p,int q,int f){return fm(q,evalf(f,p))^fm(p,evalf(f,q));}
int U[16][35],ann[16][35],forms[16][35];
void initForms(){for(int r=2;r<16;r++)for(int pi=0;pi<35;pi++){int p=__builtin_ctz(planes[pi]),q=__builtin_ctz(planes[pi]^(1<<p));int mask=0;for(int u:{0,1,r,1^r})for(int v:{0,1,r,1^r})mask|=1<<(fm(q,u)^fm(p,v));U[r][pi]=mask;int n=0,norm=0;for(int a=1;a<16;a++){bool ok=1;for(int x=0;x<16;x++)if((mask>>x&1)&&__builtin_parity(a&x)){ok=0;break;}if(ok){n++;norm=a;}}ann[r][pi]=n;if(n==1)for(int j=0;j<12;j++)if(__builtin_parity(norm&coeff(p,q,1<<j)))forms[r][pi]|=1<<j;}}
bool cert(const vector<int>& P){for(int r=2;r<16;r++){bool full=0;for(int i:P)if(U[r][i]==65535)full=1;if(full)continue;if(P.size()!=3)return false;int c=0;for(int i:P){if(ann[r][i]!=1)return false;c^=forms[r][i];}if(c)return false;}return true;}
int main(int argc,char**argv){init();initcolors();setupPlanes();setupK();initForms();auto inputs=readInputs(argc>1?argv[1]:"allalign42.out");auto rs=readMaps(argc>2?argv[2]:"all_geometry_maps.txt");ofstream out(argc>3?argv[3]:"persistent_certificates.txt");int nPair[10]={},nTriple[10]={};map<int,int> maps;set<vector<int>> uniq;
 for(const auto&r:rs){auto it=find_if(inputs.begin(),inputs.end(),[&](const QInput&i){return i.align==r.align&&i.index==r.index;});assert(it!=inputs.end());M tau=matrixFromCols(it->tau);int a=r.A&15,b=r.B&15;for(int t=0;t<16;t++){assert(ev[r.A][t]==fm(a,t));assert(ev[r.B][t]==fm(b,t));}
 array<int,256> phi;for(int t=0;t<256;t++){int f=0;for(int j=0;j<4;j++){if(t>>j&1)f^=r.F[j];if(t>>(j+4)&1)f^=r.J[j];}phi[t]=f;}auto Q=quotient(*it);assert(set<int>(phi.begin(),phi.end())==set<int>(Q.begin(),Q.end()));
 // Recheck the necessary plane incidence for all rank-two top words, with actual tau.
 map<int,vector<int>> fibers;for(int t=1;t<256;t++){int u=t&15,v=t>>4,w=fm(a,u)^fm(b,v);int e=0;for(int z:{u,v,w,u^v,u^w,v^w,u^v^w})if(z)e|=1<<z;if(__builtin_popcount(e)!=3)continue;int i=pindex[e];assert(i>=0);fibers[i].push_back(t);for(int j=0;j<35;j++)if(rawK[phi[t]]>>j&1){int p=__builtin_ctz(planes[j]),q=__builtin_ctz(planes[j]^(1<<p));assert(pcolor[i]==pc[ev[tau][p]][ev[tau][q]]);}}
 assert(fibers.size()==35);for(auto&[i,ts]:fibers){assert(ts.size()==3);if(pcolor[i]!=special)for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)assert(!(rawK[phi[ts[j]]]&rawK[phi[ts[k]]]));}
 int bestx=0,bestu=0,bestv=0;vector<int> best;for(int x=1;x<8;x++){int u=(x&2?1:0)^(x&4?b:0),v=(x&1?1:0)^(x&4?a:0);assert(u||v);int w=fm(a,u)^fm(b,v);int scale=fpower(u?u:(v?v:w),14);u=fm(u,scale);v=fm(v,scale);vector<int> P;for(int i=0;i<35;i++){int p=__builtin_ctz(planes[i]),q=__builtin_ctz(planes[i]^(1<<p));bool ok=1;for(int t=1;t<16;t++)if(coeff(p,q,phi[fm(u,t)+16*fm(v,t)])){ok=0;break;}if(ok)P.push_back(i);}
 auto accept=[&](vector<int> c){if(!cert(c))return;if(best.empty()||c.size()<best.size()){best=c;bestx=x;bestu=u;bestv=v;}};
 for(size_t i=0;i<P.size();i++)for(size_t j=i+1;j<P.size();j++)accept({P[i],P[j]});if(best.size()!=2)for(size_t i=0;i<P.size();i++)for(size_t j=i+1;j<P.size();j++)for(size_t k=j+1;k<P.size();k++)accept({P[i],P[j],P[k]});}
 assert(!best.empty()); // No quotient extra-coset choice can survive the certificate.
 // Independent literal check on all 14*4096 choices (no quotient normalization needed).
 for(int r0=2;r0<16;r0++)for(int f0=0;f0<4096;f0++){bool bad=0;for(int i:best){int p=__builtin_ctz(planes[i]),q=__builtin_ctz(planes[i]^(1<<p));if(U[r0][i]>>coeff(p,q,f0)&1){bad=1;break;}}assert(bad);}
 (best.size()==2?nPair[r.align]:nTriple[r.align])++;maps[r.align]++;uniq.insert(best);out<<"CERT "<<r.align<<" "<<r.index<<" "<<r.id<<" "<<r.A<<" "<<r.B<<" "<<bestx<<" "<<bestu<<" "<<bestv;for(int x:r.F)out<<" "<<x;for(int x:r.J)out<<" "<<x;out<<" "<<best.size();for(int i:best){int p=__builtin_ctz(planes[i]),q=__builtin_ctz(planes[i]^(1<<p));out<<" "<<p<<" "<<q;}out<<"\n";}
 for(int i=1;i<=9;i++)cout<<"ALIGN "<<i<<" maps "<<maps[i]<<" pair "<<nPair[i]<<" triple "<<nTriple[i]<<"\n";cout<<"TOTAL "<<rs.size()<<" distinct plane certificates "<<uniq.size()<<" zero extra cosets\n";
}
