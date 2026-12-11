#define SIX_GEOM_NO_MAIN
#include "SixGeom31.cpp"
#include <tuple>
#include <sstream>
#include <fstream>
using Vec=vector<int>;
using Mat=vector<Vec>;
int pows[17][10],weights[17];
vector<pair<int,int>> tests[10];
Mat nullspace(Mat a,int n){int m=a.size(),r=0;vector<int> piv;for(int j=0;j<n&&r<m;j++){int i=r;while(i<m&&!a[i][j])i++;if(i==m)continue;swap(a[r],a[i]);int c=inv(a[r][j]);for(int k=j;k<n;k++)a[r][k]=mod(a[r][k]*c);for(int i=0;i<m;i++)if(i!=r&&a[i][j]){int c=a[i][j];for(int k=j;k<n;k++)a[i][k]=mod(a[i][k]-c*a[r][k]);}piv.push_back(j);r++;}Mat B;for(int j=0;j<n;j++)if(find(piv.begin(),piv.end(),j)==piv.end()){Vec b(n);b[j]=1;for(int i=0;i<r;i++)b[piv[i]]=mod(-a[i][j]);B.push_back(b);}return B;}
bool full(const Mat& B,int n){for(int i=0;i<n;i++){bool yes=false;for(auto& b:B)if(b[i])yes=true;if(!yes)return false;}return true;}
vector<pair<int,int>> crosses(const array<int,6>& l,int A){set<pair<int,int>> c;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int x=roots[l[i]][l[j]];if(x<17&&!(A>>x&1))c.insert({x,mod(l[i]/17*x+l[i]%17)});}return {c.begin(),c.end()};}
Vec column(const Prof& d,int line,int j){Vec c;int a=line/17,b=line%17;for(auto [u,v]:tests[j]){int s=0;for(int x=0;x<17;x++)if(d[x]>=0&&weights[x])s+=weights[x]*pows[x][u]*pows[mod(a*x+b)][v]*d[x];c.push_back(mod(s));}return c;}
Vec crosscol(pair<int,int> xy,int j){Vec c;auto [x,y]=xy;for(auto [u,v]:tests[j])c.push_back(mod(weights[x]*pows[x][u]*pows[y][v]));return c;}
struct Moment {const AData& A;array<int,6> lines;array<vector<Prof>,6> pro;array<vector<Vec>,6> cs;array<int,6> pick{};vector<pair<int,int>> cr;vector<Vec> cc;long long tuples=0,passed=0;map<int,long long> dims;bool output;
 Moment(const AData& A,bool output):A(A),output(output){}
 void rec(int n){if(n==6){tuples++;int m=tests[1].size(),k=6+cr.size();Mat M(m,Vec(k));for(int i=0;i<m;i++){for(int j=0;j<6;j++)M[i][j]=cs[j][pick[j]][i];for(int j=6;j<k;j++)M[i][j]=cc[j-6][i];}Mat B=nullspace(M,k);if(!full(B,6))return;passed++;dims[B.size()]++;if(output){printf("%d",A.A);for(int x:lines)printf(" %d",x);for(int x:pick)printf(" %d",x);printf(" %zu",B.size());puts("");}return;}for(int p=0;p<(int)pro[n].size();p++){pick[n]=p;rec(n+1);}}
 void run(array<int,6> l){lines=l;cr=crosses(l,A.A);cc.clear();for(auto xy:cr)cc.push_back(crosscol(xy,1));for(int i=0;i<6;i++){Key k=0;for(int j=0;j<6;j++)if(i!=j)k=insert(k,roots[l[i]][l[j]]);auto it=A.full.find(k);if(it==A.full.end())abort();pro[i]=it->second;cs[i].clear();for(auto& d:pro[i])cs[i].push_back(column(d,l[i],1));}rec(0);}
};
vector<AData> load(istream& in){int N;in>>N;vector<AData> a(N);for(auto& x:a){int M;in>>x.A>>M;for(int i=0;i<M;i++){vector<int> rr(5);for(int& t:rr)in>>t;int n;in>>n;vector<Prof> p(n);for(auto& v:p)for(int& t:v)in>>t;x.full.emplace(enc(rr),p);}}return a;}
void setup(){for(int i=0;i<289;i++)for(int j=0;j<289;j++)roots[i][j]=crossing(i,j);for(int x=0;x<17;x++){pows[x][0]=1;for(int i=1;i<10;i++)pows[x][i]=pows[x][i-1]*x%17;}for(int j=1;j<=9;j++)for(int u=0;u+j<=9;u++)for(int v=0;u+v+j<=9;v++)tests[j].push_back({u,v});}
void setw(int A){for(int x=0;x<17;x++){int w=1;for(int a=0;a<17;a++)if(A>>a&1)w=mod(w*(x-a));weights[x]=w;}}
#ifndef SIX_MOM_NO_MAIN
int main(int argc,char** argv){setup();ifstream in("allow.txt");auto aa=load(in);map<int,int> id;for(int i=0;i<(int)aa.size();i++)id[aa[i].A]=i;int kind=argc>1?atoi(argv[1]):0;long long count=0,tuples=0,pass=0;map<int,long long> ds;for(auto& a:aa){setw(a.A);Moment M(a,true);long long cc=0;if(kind==1){for(int t=0;t<17;t++)for(auto& slopes:aa){array<int,6> l;int k=0;for(int s=0;s<17;s++)if(slopes.A>>s&1)l[k++]=s*17+mod(-s*t);M.run(l);cc++;}}else {ifstream g("geom.txt");int A;array<int,6> l;while(g>>A){for(int& x:l)g>>x;if(A!=a.A)continue;int t=roots[l[0]][l[1]];bool conc=true;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(roots[l[i]][l[j]]!=t)conc=false;if(conc)continue;M.run(l);cc++;}}count+=cc;tuples+=M.tuples;pass+=M.passed;for(auto [d,n]:M.dims)ds[d]+=n;fprintf(stderr,"A=%d count=%lld tuples=%lld pass=%lld\n",a.A,cc,M.tuples,M.passed);}fprintf(stderr,"total %lld tuples %lld passed %lld dims",count,tuples,pass);for(auto [d,n]:ds)fprintf(stderr," %d:%lld",d,n);puts("");fprintf(stderr,"\n");return 0;}
#endif
