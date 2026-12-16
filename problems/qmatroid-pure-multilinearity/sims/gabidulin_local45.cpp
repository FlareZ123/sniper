#define main oldmain
#include "gabidulin_interpolation45.cpp"
#undef main
// Projective coordinates on the plane b0*x+b1*x^2+b2*x^4=0: ratio b2/b1, or infinity.
int cross(int a,int b,int c,int d){ // ratio (d-b)(c-a)/((d-a)(c-b)), projective; use pair determinant.
 auto det=[](int x,int y){if(x==256||y==256)return x==y?0:1;return x^y;};
 int num=mt[det(d,b)][det(c,a)],den=mt[det(d,a)][det(c,b)];if(!den)return 256;return mt[num][iv[den]];
}
bool subline(const vector<int>& A){if(A.size()<17)return false;for(int i=0;i<(int)A.size();i++)for(int j=i+1;j<(int)A.size();j++)for(int k=j+1;k<(int)A.size();k++){int n=0;for(int t:A){int u=cross(A[i],A[j],A[k],t);if(u==256||pw[u][4]==u)n++;}if(n==17)return true;}return false;}
array<U,3> point(int p,int t){U b1=t==256?0:1,b2=t==256?1:t;return {U(mt[b1][p]^mt[b2][mt[p][pw[p][1]]]),b1,b2};}
array<U,3> normal(array<U,3>a,array<U,3>b){return {U(mt[a[1]][b[2]]^mt[a[2]][b[1]]),U(mt[a[0]][b[2]]^mt[a[2]][b[0]]),U(mt[a[0]][b[1]]^mt[a[1]][b[0]])};}
int dot(array<U,3>a,array<U,3>b){return mt[a[0]][b[0]]^mt[a[1]][b[1]]^mt[a[2]][b[2]];}
int main(){init();enumerate();auto reps=exceptional();map<int,int> hist,cover;int sb=0;uint64_t tests=0;int surv=0;for(int x:reps){int good=0;auto a=polys[x];vector<pair<int,vector<int>>> allowed;for(int y=1;y<8;y++){int p=0;for(int i=0;i<3;i++)if(y>>i&1)p^=bases[x][i];bitset<257>s;for(int k=0;k<(int)polys.size();k++)if(k!=x){array<U,3>b;for(int j=0;j<3;j++)b[j]=polys[k][j]^a[j];if(mt[b[0]][p]^mt[b[1]][pw[p][1]]^mt[b[2]][pw[p][2]])continue;assert(b[1]||b[2]);int z=b[1]?mt[b[2]][iv[b[1]]]:256;s.set(z);}vector<int>A;for(int t=0;t<=256;t++)if(!s[t])A.push_back(t);cover[A.size()]++;if(A.size()>32)continue;if(subline(A)){sb++;continue;}good++;allowed.push_back({p,A});}hist[good]++;assert(good>=2);sort(allowed.begin(),allowed.end(),[](auto&a,auto&b){return a.second.size()<b.second.size();});for(int t:allowed[0].second)for(int u:allowed[1].second){tests++;auto p=point(allowed[0].first,t),q=point(allowed[1].first,u);auto n=normal(p,q);assert(n[0]||n[1]||n[2]);bool ok=true;for(int k=0;k<(int)polys.size();k++)if(k!=x){array<U,3>b;for(int j=0;j<3;j++)b[j]=polys[k][j]^a[j];if(!dot(n,b)){ok=false;break;}}if(ok)surv++;}}
for(auto [k,v]:hist)cout<<"good "<<k<<":"<<v<<"\n";for(auto [k,v]:cover)cout<<"allowed "<<k<<":"<<v<<"\n";cout<<"sublines "<<sb<<", field plane tests "<<tests<<", survivors "<<surv<<"\n";assert(sb==0&&surv==0);}
