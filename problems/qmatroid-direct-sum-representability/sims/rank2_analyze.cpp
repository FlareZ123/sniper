/* Exact rank-two flattening and pencil-type diagnosis of ternary degree-11 winners.
   g++ -O3 -march=native -std=c++17 -fopenmp rank2_analyze.cpp -o rank2_analyze
   ./rank2_analyze < rank8_wins.txt  (or a budget12 WIN file)
*/
#define main rank8_census_unused_main
#include "rank8_census.cpp"
#undef main
vector<W> projective2(const vector<W>&b){vector<W> r;for(size_t i=0;i<b.size();i++)for(W z:span(vector<W>(b.begin(),b.begin()+i)))r.push_back(norm(add(z,b[i])));return r;}
bool singular(W x){return mod(at(x,0)*at(x,3)-at(x,1)*at(x,2))==0;}
bool anisotropic(const vector<W>&b){assert(b.size()==2);for(W x:projective2(b))if(singular(x))return false;return true;}
struct R{int rank;bool a,b;};
R flatten(W t,int cut){int U[2],V[2],i=0,j=0;for(int k=0;k<4;k++)if(cut>>k&1)U[i++]=k;else V[j++]=k;assert(i==2&&j==2);vector<W> u(4),v(4);for(i=0;i<4;i++)for(j=0;j<4;j++){int s=((i&1)<<U[0])+((i>>1)<<U[1])+((j&1)<<V[0])+((j>>1)<<V[1]);u[i]|=sc(mon(j),at(t,s));v[j]|=sc(mon(i),at(t,s));}u=basis(u);v=basis(v);assert(u.size()==v.size());return {(int)u.size(),u.size()==2&&anisotropic(u),v.size()==2&&anisotropic(v)};}
vector<W> kern(const Field&F,const vector<Pair>&v){Map m;for(int s=0;s<16;s++){W p=1;for(int i=0;i<4;i++)p=F.mm(p,v[i][s>>i&1]);m.insert(p,mon(s));}return m.ker;}
int main(){setup();realsetup();string line;int rows=0,all3=0,none=0,r2only=0;array<int,3> num{};while(getline(cin,line)){if(line.empty())continue;istringstream s(line);string tag;int k,p[3][2],f;s>>tag>>k>>p[0][0]>>p[0][1]>>p[1][0]>>p[1][1]>>p[2][0]>>p[2][1]>>f;assert(tag=="WIN"&&irr(pack(f)));Field F(pack(f));vector<Pair> v={{1,2}};for(auto &a:p)v.push_back({pack(a[0]),pack(a[1])});auto K=kern(F,v);int rr=0,bb=0,r1=0;int ct[3]={};bool tr=true;for(int omit=0;omit<4;omit++){Map m;for(int k=0;k<16;k++)if(!(k>>omit&1)){W p=1;for(int j=0;j<4;j++)if(j!=omit)p=F.mm(p,v[j][k>>j&1]);m.insert(p,mon(k));}tr&=m.rank==8;}
for(W t:projective2(K)){assert(!realtab[code(t)]);int k=0;for(int cut:{3,5,9}){auto x=flatten(t,cut);assert(x.rank>=2);if(x.rank==2){assert(x.a||x.b);ct[k]++;rr++;bb+=x.a&&x.b;}k++;}}
rows++;all3+=tr;none+=tr&&!rr;r2only+=tr&&rr;for(int j=0;j<3;j++)num[j]+=ct[j];cout<<line<<" finiteall3="<<tr<<" r2="<<rr<<" bothAnis="<<bb<<" cuts="<<ct[0]<<","<<ct[1]<<","<<ct[2]<<"\n";}
cerr<<"DONE rows="<<rows<<" all3="<<all3<<" all3_no_rank2="<<none<<" all3_has_rank2="<<r2only<<" totals="<<num[0]<<","<<num[1]<<","<<num[2]<<"\n";}
