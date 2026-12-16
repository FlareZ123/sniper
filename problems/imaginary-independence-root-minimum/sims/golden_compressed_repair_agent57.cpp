#define main neutral_original_main
#include "neutral_core_repair_agent57.cpp"
#undef main
// For each possible deletion, quotient the repair bases by their complete clique-margin vector.
// A representative is retained so any discovered root can be reconstructed.
using SmallRow=array<uint16_t,12>;
struct H { size_t operator()(string const& s)const{return hash<string>{}(s);} };
struct Compressed:Problem {
 int64_t minatom[6][15][8],maxatom[6][15][8];
 vector<vector<uint8_t>> inc;
 void setup(vector<int> a){init(a);inc.assign(N,vector<uint8_t>(clq.size()));for(int z=0;z<N;z++)for(size_t i=0;i<clq.size();i++)inc[z][i]=(z&clq[i])==clq[i];for(int j=0;j<6;j++)for(int k=0;k<15;k++)for(int d=0;d<8;d++){minatom[j][k][d]=min({eval(atom[j][k],d),eval(atom[j][k+1],d),eval(atom[j][k+2],d)});maxatom[j][k][d]=max({eval(atom[j][k],d),eval(atom[j][k+1],d),eval(atom[j][k+2],d)});}}
 string signature(Row const&r){string s(clq.size(),0);for(int a:r)for(size_t i=0;i<s.size();i++)s[i]+=inc[a][i];return s;}
 bool loose(string const&s){for(int d=0;d<8;d++){int64_t l=eval(atom[0][int(s[0])+2],d),h=l;for(size_t i=1;i<s.size();i++){int j=pc[clq[i]],k=s[i];l+=minatom[j][k][d];h+=maxatom[j][k][d];}if(l>0||h<0)return false;}return true;}
};
int main(int argc,char**argv){assert(argc>=4);atom[0][0]={1,0,0,0};for(int k=1;k<27;k++)atom[0][k]=atom[0][k-1]+X(atom[0][k-1]);for(int s=1;s<27;s++)for(int k=0;k<27;k++)atom[s][k]=X(atom[s-1][k]);vector<Row> states;ifstream f(argv[1]);while(1){Row a(14);if(!(f>>a[0]))break;for(int i=1;i<14;i++)assert(f>>a[i]);states.push_back(a);}assert(states.size()==16292);int begin=atoi(argv[2]),end=atoi(argv[3]);for(int d=begin;d<end;d++){
 vector<int>E;for(int i=0;i<13;i++)if(i!=d)E.push_back(d<0?orig[14+i]>>14:del(orig[14+i]>>14,d));Compressed p;p.setup(E);
 unordered_map<string,SmallRow,H> bases;uint64_t raw=0;unordered_set<Row,HashR> rawBases;
 for(auto a:states){if(d>=0)for(int &x:a)x=del(x,d);sort(a.begin(),a.end());string s=p.signature(a);for(int i=0;i<14;i++)for(int j=i+1;j<14;j++){int first=d<0?j+1:14,last=d<0?14:15;for(int k=first;k<last;k++){
  raw++;string t=s;auto const &b1=p.inc[a[i]],&b2=p.inc[a[j]];if(d<0){auto const&b3=p.inc[a[k]];for(size_t l=0;l<t.size();l++)t[l]-=b1[l]+b2[l]+b3[l];}else for(size_t l=0;l<t.size();l++)t[l]-=b1[l]+b2[l];
  if(bases.find(t)!=bases.end())continue;
  SmallRow rep{};int h=0;for(int l=0;l<14;l++)if(l!=i&&l!=j&&l!=k)rep[h++]=a[l];assert(h==(d<0?11:12));bases.emplace(move(t),rep);
 }}}
 cerr<<"d="<<d<<" cliques="<<p.clq.size()<<" raw="<<raw<<" compressed="<<bases.size()<<endl;
 uint64_t survivors=0;for(auto const&[s,b]:bases)if(p.loose(s)){survivors++;Row r(b.begin(),b.begin()+(d<0?11:12));if(p.solve(r))return 1;}
 cerr<<"DONE d="<<d<<" compressed="<<bases.size()<<" loose_survivors="<<survivors<<" exact_checked="<<p.checked<<" passed="<<p.passed<<" probes="<<p.probes<<" collisions="<<p.collisions<<endl;
}}
