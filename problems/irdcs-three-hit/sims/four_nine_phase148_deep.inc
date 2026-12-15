// Exhaustive branching on the smallest remaining required point/modulus.
// Node limits return UNKNOWN; a literal cover is verified before FOUND.
enum class Outcome {Dead,Unknown,Found};
long long deepNodes=0,deepLimit=0;int deepMaxDepth=0;vector<int> witness;
Outcome searchAny(const Case& z,State& s,int depth){
  if(deepNodes>=deepLimit)return Outcome::Unknown;++deepNodes;deepMaxDepth=max(deepMaxDepth,depth);if(deepNodes%100==0)cerr<<"NODES "<<z.m<<" "<<deepNodes<<" "<<depth<<"\n";
  if(!units(z,s)||!arcs(s)||!units(z,s))return Outcome::Dead;
  if(!phase(z,s,1,1,true))return Outcome::Dead;
  vector<int> choice;
  auto take=[&](const vector<int>& v){vector<int> q;for(int i:v)if(s.live[i])q.push_back(i);if(q.empty())return false;if(q.size()>1&&(choice.empty()||q.size()<choice.size()))choice=move(q);return true;};
  for(int d=FIRST;d<D;++d)if(s.must[d]&&!take(byD[d]))return Outcome::Dead;
  for(int x=1;x<=N;++x)if(!take(byP[x]))return Outcome::Dead;
  if(choice.empty()){
    array<int,N+1> point{};array<int,D> ds{};int H=0,T=0,A=0;
    for(int i:s.ids){auto&r=rows[i];++ds[r.d];H+=r.d>=HIGH;T+=(r.d>=MID&&r.d<HIGH)?r.k:0;A+=r.k==9;for(int j=0;j<r.k;++j)++point[r.x[j]];}
    bool ok=H==z.H&&T==z.T&&A==4;for(int x=1;x<=N;++x)ok&=point[x]==1;for(int d=FIRST;d<D;++d)ok&=ds[d]<=1&&(!s.must[d]||ds[d]==1);
    if(ok){witness=s.ids;return Outcome::Found;}return Outcome::Unknown;
  }
  bool unknown=false;
  for(int i:choice){if(deepNodes>=deepLimit)return Outcome::Unknown;State q=s;fixRow(q,i);auto res=searchAny(z,q,depth+1);if(res==Outcome::Found)return res;if(res==Outcome::Unknown)unknown=true;}
  return unknown?Outcome::Unknown:Outcome::Dead;
}
