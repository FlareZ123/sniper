#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr int m=5,ALL=(1<<m)-1;
int pc(U x){return __builtin_popcount(x);} bool sub(U x,U y){return (x&y)==x;}
vector<int> types;vector<U> compatible;U rowmask[m]={};vector<array<U,m>> candidates;long long leaves=0,anti=0,clean=0,canon=0;
bool clean3(vector<U> const&M){for(int i=0;i<(int)M.size();i++)for(int j=i+1;j<(int)M.size();j++)for(int k=j+1;k<(int)M.size();k++){U x=M[i],y=M[j],z=M[k],u=x|y|z;if(!(x&~(y|z))||!(y&~(x|z))||!(z&~(x|y)))continue;bool found=false;for(int l=0;l<(int)M.size();l++)if(l!=i&&l!=j&&l!=k&&sub(M[l],u)){found=true;break;}if(!found)return false;}return true;}
bool canonical(U s){array<int,m>P={0,1,2,3,4};do{U t=0;for(int b=0;b<(int)types.size();b++)if(s&(1u<<b)){int y=0;for(int i=0;i<m;i++)if(types[b]&(1<<i))y|=1<<P[i];int j=lower_bound(types.begin(),types.end(),y)-types.begin();t|=1u<<j;}if(t<s)return false;}while(next_permutation(P.begin(),P.end()));return true;}
void eval(U s){leaves++;array<U,m>M{};for(int i=0;i<m;i++)M[i]=s&rowmask[i];for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(i!=j&&sub(M[i],M[j]))return;anti++;if(!clean3(vector<U>(M.begin(),M.end())))return;clean++;if(!canonical(s))return;canon++;candidates.push_back(M);}
void rec(U s,U avail){if(!avail){eval(s);return;}int j=__builtin_ctz(avail);avail&=avail-1;rec(s,avail);rec(s|(1u<<j),avail&compatible[j]);}
// All possible residual minima in a face with fixed-one A and allowed B.
vector<U> residues(array<U,m>const&M,U A,U B){vector<U> r;for(U x:M)if(sub(x,B))r.push_back(x|A);sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());vector<U> z;for(U x:r){bool min=true;for(U y:r)if(y!=x&&sub(y,x)){min=false;break;}if(min)z.push_back(x);}return z;}
bool viable(vector<U>const&R,U A){vector<U>Z;for(U x:R)Z.push_back(x&~A);U u=0;for(U x:Z)u|=x;for(U p=u;p;p&=p-1){U a=p&-p;for(U q=p;q;q&=q-1){U b=q&-q;bool miss=false;for(U z:Z)if(!(z&(a|b))){miss=true;break;}if(!miss)return false;}}return true;}
// Derived actual vertices; any face whose possible residual minima are all
// actual has its minimum clutter known exactly. Apply clean pairs and
// clean triples, plus the already proved <=4-minima exclusion.
bool eliminate(array<U,m>const&M){U Uall=0;set<U> actual;for(U x:M){Uall|=x;actual.insert(x);}for(int it=0;it<10;it++){set<U> next=actual;vector<U> V(actual.begin(),actual.end());set<U>A{0};for(U x:V)for(U y:V){U z=x&y;A.insert(z);for(U t:V)if(sub(t,z)){next.insert(z);break;}}
 for(U a:A){for(int bm=1;bm<(1<<m);bm++){U b=a;for(int i=0;i<m;i++)if(bm&(1<<i))b|=M[i];auto r=residues(M,a,b);if(r.empty())continue;bool known=true;for(U x:r)if(!actual.count(x)){known=false;break;}if(!known)continue;vector<U> er;for(U x:r)er.push_back(x&~a);if(!clean3(er)){cout<<" eliminated clean-face "<<a<<' '<<b<<" round "<<it<<endl;return true;}if(r.size()<=4&&er[0]!=0&&viable(r,a)){cout<<" eliminated small-face "<<a<<' '<<b<<" round "<<it<<endl;return true;}for(int i=0;i<(int)r.size();i++)for(int j=i+1;j<(int)r.size();j++){U x=r[i],y=r[j];bool cp=true;for(int k=0;k<(int)r.size();k++)if(k!=i&&k!=j&&sub(r[k],x|y)){cp=false;break;}if(cp)next.insert(x|y);}}}
 if(next==actual)return false;actual.swap(next);
 }return false;}
int main(){for(int t=1;t<ALL;t++)if(pc(t)<=m-2)types.push_back(t);for(int i=0;i<m;i++)for(int j=0;j<(int)types.size();j++)if(types[j]&(1<<i))rowmask[i]|=1u<<j;for(int a:types){U c=0;for(int j=0;j<(int)types.size();j++)if((a|types[j])!=ALL)c|=1u<<j;compatible.push_back(c);}rec(0,(1u<<types.size())-1);cout<<"leaves "<<leaves<<" antichain "<<anti<<" clean "<<clean<<" canonical "<<canon<<endl;long long left=0;for(auto M:candidates){U u=0;for(U x:M)u|=x;cout<<"pattern "<<u<<":";for(int j=0;j<(int)types.size();j++)if(u&(1u<<j))cout<<' '<<types[j];cout<<endl;if(!eliminate(M)){left++;cout<<"survivor"<<endl;}}cout<<"remaining "<<left<<" / "<<canon<<endl;}
