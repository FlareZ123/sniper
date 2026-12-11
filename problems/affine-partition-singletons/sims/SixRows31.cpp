#define main higher_main
#include "SixHigher31.cpp"
#undef main
// For each a in A, recover the moments of its 23-point weighted slice
// by testing the degree-five Lagrange selector times (z+b*y)^j, j<=10.
int P10[17][11];
int mult[6][13][11]; // first 11 counts induced by free last six counts
void initrows(){
 for(int x=0;x<17;x++){P10[x][0]=1;for(int j=1;j<=10;j++)P10[x][j]=mod(P10[x][j-1]*x);}
 for(int i=0;i<6;i++){
  Mat M(11,Vec(12));for(int j=0;j<=10;j++){for(int x=0;x<11;x++)M[j][x]=P10[x][j];M[j][11]=mod(-P10[11+i][j]);}
  Sol s=solve(M,11);if(!s.ok||!s.basis.empty())abort();for(int c=0;c<=12;c++)for(int x=0;x<11;x++)mult[i][c][x]=mod(c*s.x[x]);
 }
}
struct Histogram{
 Vec base;long long visited=0,passed=0;array<int,17> w{};vector<array<int,17>> hist;
 Histogram(Vec moments){Mat M(11,Vec(12));for(int j=0;j<=10;j++){for(int x=0;x<11;x++)M[j][x]=P10[x][j];M[j][11]=moments[j];}Sol s=solve(M,11);if(!s.ok||!s.basis.empty())abort();base=s.x;}
 bool dfs(int i,int rem,const array<int,11>& b,bool first=true){
  if(i==6){visited++;int sum=0;for(int t:b){if(t>12)return false;sum+=t;if(sum>rem)return false;}if(sum!=rem)return false;passed++;copy(b.begin(),b.end(),w.begin());hist.push_back(w);return first;}
  for(int c=0;c<=min(12,rem);c++){w[i+11]=c;array<int,11> a;for(int j=0;j<11;j++){int t=b[j]+mult[i][c][j];a[j]=t>=17?t-17:t;}if(dfs(i+1,rem-c,a,first))return true;}return false;
 }
 bool test(bool first=true){array<int,11>a;copy(base.begin(),base.end(),a.begin());dfs(0,23,a,first);return passed>0;}
};
Vec rowmom(int A,int a,int b,const vector<array<int,3>>& pts){Vec m(11);int den=1;for(int c=0;c<17;c++)if((A>>c&1)&&c!=a)den=mod(den*(a-c));den=inv(den);for(auto [x,y,z]:pts){int w=den;for(int c=0;c<17;c++)if((A>>c&1)&&c!=a)w=mod(w*(x-c));int t=mod(z+b*y);for(int j=0;j<=10;j++)m[j]=mod(m[j]-w*P10[t][j]);}if(m[0]!=6)abort();return m;}
#ifndef SIX_ROWS_NO_MAIN
int main(){setup();initrows();ifstream f("outpoints.txt");int A;array<int,6> lines;long long count=0,surv=0;map<pair<int,int>,int> fail;map<Vec,bool> memo;ofstream failmom("failmom.txt");while(f>>A){for(int& x:lines)f>>x;vector<array<int,3>> pts(66);for(auto& p:pts)for(int&x:p)f>>x;count++;bool ok=true;for(int a=0;a<17&&ok;a++)if(A>>a&1)for(int b=0;b<17;b++){Vec m=rowmom(A,a,b,pts);auto it=memo.find(m);bool yes;if(it!=memo.end())yes=it->second;else {Histogram H(m);yes=H.test();memo[m]=yes;}if(!yes){for(int t:m)failmom<<t<<" ";failmom<<"\n";fail[{a,b}]++;ok=false;break;}}
 if(ok){surv++;cout<<A;for(int x:lines)cout<<" "<<x;cout<<"\n";for(auto p:pts)cout<<p[0]<<" "<<p[1]<<" "<<p[2]<<"\n";}
 if(count%10==0)cerr<<count<<" survivor "<<surv<<" tests "<<memo.size()<<"\n";
}cerr<<"total "<<count<<" survivor "<<surv<<" tests "<<memo.size()<<"\n";for(auto [p,n]:fail)cerr<<p.first<<","<<p.second<<":"<<n<<" ";cerr<<"\n";}
#endif
