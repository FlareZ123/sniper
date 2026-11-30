// Independent enumeration: orbit BFS on RREF canonicalized subspaces under elementary GL generators.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <unordered_set>
using namespace std;
using Key=string;
using U=uint64_t;
int p,n,d;
int mod(int x){x%=p;return x<0?x+p:x;}
int inv(int x){for(int y=1;y<p;y++)if(x*y%p==1)return y;abort();}
Key canonical(Key a){int r=0,cols=n*n;for(int c=0;c<cols && r<d;c++){int j=r;while(j<d&&!a[j*cols+c])j++;if(j==d)continue;for(int k=0;k<cols;k++)swap(a[r*cols+k],a[j*cols+k]);int s=inv(a[r*cols+c]);for(int k=c;k<cols;k++)a[r*cols+k]=a[r*cols+k]*s%p;for(j=0;j<d;j++)if(j!=r){int t=a[j*cols+c];if(t)for(int k=c;k<cols;k++)a[j*cols+k]=mod(a[j*cols+k]-t*a[r*cols+k]);}r++;}assert(r==d);return a;}
Key trans(Key a,int i,int j){int cols=n*n;for(int b=0;b<d;b++){auto m=&a[b*cols];for(int c=0;c<n;c++)m[i*n+c]=mod(m[i*n+c]+m[j*n+c]);for(int r=0;r<n;r++)m[r*n+j]=mod(m[r*n+j]-m[r*n+i]);}return canonical(move(a));}
Key diag(Key a,int s){int cols=n*n,t=inv(s);for(int b=0;b<d;b++){auto m=&a[b*cols];for(int c=0;c<n;c++)m[c]=m[c]*s%p;for(int r=0;r<n;r++)m[r*n]=m[r*n]*t%p;}return canonical(move(a));}
Key transpose(Key a){int cols=n*n;for(int b=0;b<d;b++)for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)swap(a[b*cols+i*n+j],a[b*cols+j*n+i]);return canonical(move(a));}
U power(U a,int b){U s=1;while(b--)s*=a;return s;}
U gl(int n){U a=1;for(int i=0;i<n;i++)a*=power(p,n)-power(p,i);return a;}
unordered_set<Key> all;
void orbit(string label,Key a,U expected){a=canonical(move(a));assert(!all.count(a));vector<Key> queue;queue.push_back(a);all.insert(a);for(size_t t=0;t<queue.size();t++){auto b=queue[t];auto add=[&](Key x){if(all.insert(x).second)queue.push_back(move(x));};for(int i=0;i+1<n;i++){add(trans(b,i,i+1));add(trans(b,i+1,i));}if(p>2)add(diag(b,2));}cout<<"q="<<p<<" n="<<n<<" "<<label<<" orbit="<<queue.size()<<" expected="<<expected<<endl;assert(queue.size()==expected);}
Key curv(){Key a(d*n*n,0);for(int k=1;k<=d;k++)for(int j=0;j+k<n;j++)a[(k-1)*n*n+(j+k)*n+j]=1;return a;}
Key local(int a=0,int b=0,int c=0){Key k(d*n*n,0);for(int t=0;t<d;t++)k[t*n*n+(t+1)*n]=1;if(n==4){k[3*n+1]=a;k[3*n+2]=b;k[n*n+3*n+1]=b;k[n*n+3*n+2]=c;}return k;}
Key chain(int t,int k,int r){n=t+k+r;d=t*k+r;Key a(d*n*n,0);int b=0;for(int i=0;i<t;i++)for(int j=0;j<k;j++){a[b*n*n+(t+r+j)*n+i]=1;b++;}vector<int> v={0};for(int j=0;j<r;j++)v.push_back(t+j);v.push_back(t+r);for(int s=1;s<=r;s++){for(int j=0;j+s<(int)v.size();j++)a[b*n*n+v[j+s]*n+v[j]]=1;b++;}return a;}
void m3(int q,int l){p=q;n=l+2;d=n-1;all.clear();orbit("curvilinear",curv(),gl(n)/(power(p-1,2)*power(p,2*n-3)));U units=(p-1)*power(p,n-1);if(l==1){U x=gl(n)/(units*gl(2));auto a=local();orbit("squarezero",a,x);orbit("squarezero dual",transpose(a),x);}else{auto a=local(1,0,0);U x=gl(n)/(units*power(p,3)*power(p-1,2));orbit("rank1",a,x);orbit("rank1 dual",transpose(a),x);if(p==2){orbit("alternating",local(0,1,0),gl(n)/(units*power(p,2)*gl(2)));orbit("nonalternating",local(1,0,1),gl(n)/(units*power(p,3)*(p-1)));}else{orbit("split",local(0,1,0),gl(n)/(units*power(p,2)*2*power(p-1,2)));int ns=2;for(;;ns++){bool square=false;for(int x=1;x<p;x++)if(x*x%p==ns){square=true;break;}if(!square)break;}orbit("anisotropic",local(1,0,p-ns),gl(n)/(units*power(p,2)*2*(power(p,2)-1)));}}
U expected=l==1?(power(p,2)+1)*(power(p,2)+p+1):gl(4)*(power(p,3)+power(p,2)+p+2)/(power(p,6)*power(p-1,3)*(p+1));assert(all.size()==expected);cout<<"TOTAL "<<all.size()<<endl;}
void chains(int q,int t,int k,int r){p=q;all.clear();auto a=chain(t,k,r);U x=gl(n)/(power(p-1,2)*power(p,t*k+2*n-4)*gl(t-1)*gl(k-1));orbit("chain rectangle",a,x);}
int main(){for(int q:{2,3,5})m3(q,1);for(int q:{2,3})m3(q,2);chains(2,2,2,1);chains(2,2,1,2);chains(2,3,1,1);}
