/* Independent finite quotient-incidence checks for positive rows of rank8_census.
   g++ -O3 -march=native -std=c++17 -fopenmp rank8_positive.cpp -o rank8_positive
   ./rank8_positive < rank8_wins.txt
*/
#define main rank8_census_unused_main
#include "rank8_census.cpp"
#undef main
vector<W> projective(const vector<W>&b){vector<W> out;for(size_t i=0;i<b.size();i++){auto v=span(vector<W>(b.begin(),b.begin()+i));for(W z:v)out.push_back(norm(add(z,b[i])));}sort(out.begin(),out.end());assert(unique(out.begin(),out.end())==out.end());return out;}
W invf(const Field&F,W a){assert(a);W x=F.pow(a,P(11)-2);assert(F.mm(a,x)==1);return x;}
set<W> quot(const Field&F,const vector<W>&a,const vector<W>&b){set<W> out;auto x=projective(a),y=projective(b);for(W v:y){W vi=invf(F,v);for(W u:x)out.insert(norm(F.mm(u,vi)));}return out;}
W proj(W x,const vector<W>&b){for(int i=(int)b.size()-1;i>=0;i--)x=sub(x,sc(b[i],at(x,deg(b[i]))));return x;}
set<W> extend(const Field&F,const vector<W>&b,W r){set<W> out;auto bp=projective(b),rp=projective({1,r});for(W v:rp){W vp=v==1?r:1,sl=F.mm(vp,invf(F,v));for(W w:bp){W x=proj(F.mm(w,sl),b);assert(x);out.insert(norm(x));}}return out;}
int ranktriple(const Field&F,const array<W,4>&r,int omit){vector<W> a={1};for(int i=0;i<4;i++)if(i!=omit){int n=a.size();for(int j=0;j<n;j++)a.push_back(F.mm(a[j],r[i]));}return basis(a).size();}
int main(){setup();string tag;int k,p[3][2],f,al;int count=0,all3=0;while(cin>>tag>>k>>p[0][0]>>p[0][1]>>p[1][0]>>p[1][1]>>p[2][0]>>p[2][1]>>f>>al){assert(tag=="WIN"&&irr(pack(f)));Field F(pack(f));array<W,4> r={2,0,0,0};for(int i=1;i<4;i++)r[i]=F.mm(pack(p[i-1][1]),invf(F,pack(p[i-1][0])));for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)assert(basis({1,r[i],r[j],F.mm(r[i],r[j])}).size()==4);bool a=true;for(int i=0;i<4;i++)a&=ranktriple(F,r,i)==8;assert(a==bool(al));all3+=a;auto T=quot(F,basis({1,r[0]}),basis({1,r[1]}));auto R=[&](W c){return quot(F,basis({1,r[0],c,F.mm(r[0],c)}),basis({1,r[1],c,F.mm(r[1],c)}));};auto C=R(r[2]),D=R(r[3]);assert(T.size()==16);int same=0;for(W v:C)if(D.count(v)){assert(T.count(v));same++;}assert(same==16);for(W t:T){auto b=basis({1,r[0],t,F.mm(t,r[1])});assert(b.size()==3);auto X=extend(F,b,r[2]),Y=extend(F,b,r[3]);for(W x:X)assert(!Y.count(x));}count++;}assert(cin.eof()&&count>0);cout<<"PASS independent quotient rows="<<count<<" all3="<<all3<<"\n";}
