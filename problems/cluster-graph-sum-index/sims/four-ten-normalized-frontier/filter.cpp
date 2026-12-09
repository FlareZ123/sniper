#define main pack_main
#include "pack_group.cpp"
#undef main
// G is contained in F iff every F gap relation holds in G. The free
// coordinate gaps of F are exact unit vectors scaled by F.D.
struct Indexed{Family f;V gaps;array<int,M> base;};
Indexed indexf(Family f){Indexed z{f,{}, {}};z.base.fill(-1);for(int i=1;i<(int)f.e.size();i++){P g=f.e[i]-f.e[i-1];z.gaps.push_back(g);for(int j=0;j<f.d;j++){P u{};u[j]=f.D;if(g==u)z.base[j]=i-1;}}for(int j=0;j<f.d;j++)assert(z.base[j]>=0);return z;}
bool contains(const Indexed& F,const Indexed& G){if(F.f.d<=G.f.d)return false;for(int i=0;i<(int)F.gaps.size();i++)for(int j=0;j<G.f.d;j++){W v=0;for(int k=0;k<F.f.d;k++)v+=W(F.gaps[i][k])*G.gaps[F.base[k]][j];if(v!=W(F.f.D)*G.gaps[i][j])return false;}return true;}
int main(int argc,char**argv){assert(argc==3);int p=atoi(argv[2]);ifstream in(argv[1]);int d;I D;set<Family> all;long long n=0;while(in>>d>>D){V e(p);for(auto& x:e)for(int j=0;j<d;j++)in>>x[j];auto f=canonical(e,d);assert(f.D==D&&f.e==e);all.insert(reflectCanon(f));n++;}vector<Indexed> keep;long long removed=0;for(auto it=all.rbegin();it!=all.rend();it++){auto z=indexf(*it);bool ok=true;V rev;for(int i=p-1;i>=0;i--)rev.push_back(z.f.e.back()-z.f.e[i]);auto rz=indexf(canonical(rev,z.f.d));for(auto& F:keep){if(F.f.d<=z.f.d)break;if(contains(F,z)||contains(F,rz)){ok=false;break;}}if(ok)keep.push_back(move(z));else removed++;}map<int,int> cnt;for(auto&z:keep){auto&f=z.f;cnt[f.d]++;cout<<f.d<<" "<<f.D;for(auto x:f.e)for(int j=0;j<f.d;j++)cout<<" "<<x[j];cout<<"\n";}cerr<<"FILTER input "<<n<<" reflection "<<all.size()<<" contained "<<removed<<" kept "<<keep.size()<<" dims ";for(auto [k,v]:cnt)cerr<<k<<":"<<v<<" ";cerr<<endl;}
