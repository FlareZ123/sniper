#include <bits/stdc++.h>
using namespace std;
struct Field{int q,mod,n;vector<vector<int>> m;vector<int> log,exp; Field(int q,int mod):q(q),mod(mod),n(q-1),m(q,vector<int>(q)),log(q,-1),exp(2*(q-1)) {for(int x=0;x<q;x++)for(int y=0;y<q;y++){int r=0,a=x,b=y;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&q)a^=mod;}m[x][y]=r;}int g=0;for(int a=2;a<q;a++){int x=1,c=0;do{x=m[x][a];c++;}while(x!=1&&c<q);if(c==n){g=a;break;}}assert(g);int x=1;for(int i=0;i<2*n;i++){exp[i]=x;if(i<n)log[x]=i;x=m[x][g];}} int mul(int a,int b){return m[a][b];} int pow(int a,int e){assert(a);e=(e%n+n)%n;return exp[(log[a]*e)%n];}};
struct Row{int a,b,d; vector<int> col;};
struct Solver {int n,C,W; vector<Row> rows; vector<vector<int>> inc; vector<vector<uint64_t>> cb; vector<uint64_t> active;vector<int> chosen;vector<char> used; unsigned long long nodes=0; 
 Solver(int C,vector<Row> rows):n(rows.size()),C(C),W((n+63)/64),rows(move(rows)),inc(C),cb(C,vector<uint64_t>(W)),active(W,~0ull),used(C){if(n%64)active.back()=(1ull<<(n%64))-1;for(int i=0;i<n;i++)for(int c:this->rows[i].col){inc[c].push_back(i);cb[c][i/64]|=1ull<<(i%64);}}
 bool dfs(vector<uint64_t> const& bits,int left){nodes++;if(!left)return true;int best=-1,mincnt=INT_MAX;
 // Exact MRV, scan sparse incidences at deep levels; early break on singleton.
 int activecnt=0;for(auto b:bits)activecnt+=__builtin_popcountll(b);
 for(int c=0;c<C;c++)if(!used[c]){int count=0;if(activecnt<30){for(int i:inc[c]){count+=(bits[i/64]>>(i%64))&1;if(count>=mincnt)break;}}else{for(int w=0;w<W;w++){count+=__builtin_popcountll(bits[w]&cb[c][w]);if(count>=mincnt)break;}}if(count<mincnt){mincnt=count;best=c;if(!count)return false;if(count==1)break;}}
 assert(best>=0);vector<uint64_t> next(W);for(int i:inc[best])if((bits[i/64]>>(i%64))&1){auto &cs=rows[i].col; for(int c:cs){assert(!used[c]);used[c]=1;}next=bits;for(int c:cs)for(int w=0;w<W;w++)next[w]&=~cb[c][w];chosen.push_back(i);if(dfs(next,left-cs.size()))return true;chosen.pop_back();for(int c:cs)used[c]=0;}return false;
 }
 bool solve(){return dfs(active,C);}
};
bool instance(int q,int mod,int k,int v,unsigned long long &total){int n=q-1;Field F(q,mod);assert(gcd(k-1,n)==1);vector<vector<int>> slot(q,vector<int>(q,-1));int C=2*n;for(int x=0;x<q;x++)for(int w=0;w<q;w++)if((x||w)&&F.mul(x,w)!=1&&F.mul(x,w)!=v)slot[x][w]=C++;assert(C==n*(n+2));vector<Row> rows;int forb=0,coll=0;
 for(int a=1;a<q;a++)for(int b=1;b<q;b++)for(int d=1;d<q;d++)if(b!=d){vector<int> cs={a-1,n+F.mul(F.pow(b,1-k),F.pow(F.mul(a,d),-k))-1};bool ok=true;for(int t=1;t<q;t++){int x=F.mul(F.pow(t,-k),t^b),w=F.mul(F.mul(F.pow(t,k-1),a),t^d);int c=slot[x][w];if(c<0){forb++;ok=false;break;}cs.push_back(c);}if(!ok)continue;sort(cs.begin(),cs.end());if(unique(cs.begin(),cs.end())!=cs.end()){coll++;continue;}rows.push_back({a,b,d,cs});}
 cout<<"q="<<q<<" k="<<k<<" v="<<v<<" rows="<<rows.size()<<" forbidden="<<forb<<" selfcoll="<<coll<<" cols="<<C<<endl;
 Solver s(C,move(rows));bool yes=s.solve();total+=s.nodes;cout<<"nodes="<<s.nodes<<" status="<<(yes?"YES":"NO")<<endl;
 if(yes){assert(s.chosen.size()==size_t(n));for(int z=0;z<=q;z++){int Y=z<q,Z=z<q?z:1;vector<vector<int>> seen(q,vector<int>(q));for(int i:s.chosen){auto R=s.rows[i];for(int r=1;r<q;r++){int t=F.mul(F.pow(r,-1),Z),x=F.mul(F.pow(r,k),t^F.mul(R.b,Y)),w=F.mul(F.mul(F.pow(r,1-k),R.a),t^F.mul(R.d,Y));assert(++seen[x][w]==1);}}for(int x=0;x<q;x++)for(int w=0;w<q;w++){int yz=F.mul(Y,Z);bool want=(x||w)&&F.mul(x,w)!=yz&&F.mul(x,w)!=F.mul(v,yz);assert(seen[x][w]==want);}}for(int i:s.chosen){auto r=s.rows[i];cout<<r.a<<","<<r.b<<","<<r.d<<" ";}cout<<" pointwise PASS"<<endl;}
 return yes;
}

int main(){unsigned long long dummy=0,total=0;assert(instance(4,7,0,2,dummy));assert(instance(8,11,2,2,dummy));Field F(32,37);set<int> rem;for(int a=2;a<32;a++)rem.insert(a);vector<int> reps;while(!rem.empty()){int v=*rem.begin();reps.push_back(v);set<int> orb;int x=v;for(int j=0;j<5;j++){orb.insert(x);orb.insert(F.pow(x,-1));x=F.mul(x,x);}for(int a:orb)assert(rem.erase(a)==1);}assert((reps==vector<int>{2,3,6}));for(int v:reps)for(int k=2;k<=16;k++)assert(!instance(32,37,k,v,total));assert(total==4073401);cout<<"45 exact NO cases; "<<total<<" recursion nodes PASS\n";}
