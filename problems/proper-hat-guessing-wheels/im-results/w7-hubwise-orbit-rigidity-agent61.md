# W7 eight-colour near-strategy: hubwise orbit rigidity

Agent 61, 2026-12-10, issue #4324. New exact restricted-family obstruction; unrestricted W7 remains open (7..9). Independent nonauthor review pending.

## Theorem

Let S be the seven normalized 7-by-7 tables of Agent 110's near-strategy (the literal seed in [w7_eight_near_agent110.py](../sims/w7_eight_near_agent110.py), blob 6c15327ba51c726bfc974d15f5cd0545899f3853). For any hub colour h, call its seven rim rules a *seed conjugate* if, independently for that hub, one bijection of the entire eight-colour palette takes h to 0 and one dihedral reorientation of the seven-cycle takes its rim positions to the seed positions, with all guesses transported back. Thus this class allows arbitrary colour bijections and arbitrary rotations/reflections separately at each hub, not just translation-equivariance.

**Every winning eight-colour W7 strategy has at most four seed-conjugate hub worlds.** The bound four is sharp for pairwise compatible seed-conjugate worlds (not a winning wheel). In particular, no independently relabelled and reoriented copy of the seed at each hub can be a winning strategy.

## Proof

A pair of different hub colours is compatible if no proper cyclic rim word avoiding both is missed by every rim player in both hub worlds. A winning wheel strategy requires every pair to be compatible, since the hub observes the same rim word in both worlds and can make only one guess. Conversely, pairwise compatibility suffices: for every rim word at most one absent hub colour is all-wrong, which the hub guesses if present.

Normalize the first conjugate to the seed. Let t be the second hub's colour in this normalization, so 1 <= t <= 7. The second conjugate is specified relative to the first by a permutation p of 0..7 with p(t)=0 and by a dihedral permutation D of rim positions. We write D(i)=i+r mod 7 or D(i)=-(i+r) mod 7, with 0<=r<7. A simultaneous miss is exactly a proper cyclic word w over {1,...,7} excluding t such that S misses w and S misses z, where z[D(i)]=p(w[i]). No symmetry of the seed is assumed; reflection transports ordered neighbour inputs by reordering the word.

There are 7*7!*14=493,920 possible relative configurations. The finite certificate below proves that all except the six configurations D=identity, p(x)=x xor t with t in {1,2,3,5,6,7} have a simultaneous-miss witness. For each t the listed words are verified proper, avoid 0,t, and are all-wrong under S. For every excluded relative configuration one of the listed words has a proper transformed word all-wrong under S. The six remaining configurations are independently verified compatible by exhaustive enumeration of all proper cyclic words avoiding 0,t (5^7-5=78,120 for each t).

Now consider any mutually compatible collection of conjugates, and normalize one of them to S. Each other conjugate has the identical relative rim orientation and a translation by some t other than 0 or 4. Distinct hub colours have distinct t. Between two such conjugates the relative colour permutation is translation by their XOR difference; by the classification that difference cannot be 4. Hence the selected normalized hub colours form a set containing at most one member of each of the four disjoint pairs {x,x xor 4}. Its size is at most four. The four choices 0,1,2,3 give a pairwise compatible collection, proving sharpness in the stated sense. This does not claim that the remaining four hub worlds can be completed.

## Reproduction certificate

The following standalone C++17 program needs no solver, network, or external data. Compile with `g++ -O3 -std=c++17 orbit61.cpp -o orbit61`. Its certificate comprises 332 words and verifies all 493,914 excluded configurations plus all 468,720 proper words for the six compatible ones. Each exclusion checks a literal witness, not a heuristic search result. Completeness of the configuration loop follows from enumerating every permutation of the sorted eight-colour array exactly once and every one of the 14 dihedral maps for the seven possible t. Local legality is checked separately. The local execution returned exit status zero with the counts below. The checker is ordinary exact C++, not yet a full Lean formalization.

```cpp
#include <algorithm>
#include <array>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using Word=std::array<int,7>;
using Perm=std::array<int,8>;
const std::string seed[7]={"6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"};
const std::string cert[7]={
"3434276 2754646 2326457 3747237 2473725 5257534 7354243 6563464 5645356 3472635 4235767 3575274 5743262 5363742 3624232 6732567 2765327 7647376 2324753 7525645 7373675 4525756 5354323 4323562 2457423 5264727 6765342 6725437 3474757 5626574 4676242 2434764 5456427 4727353 6453272 4527245 2457373 5632747 7374526 7343646 4253473 7645453 6734372 5643464 3427267 3432654 7575473",
"5371616 1765347 4641575 7145463 4346561 6734757 6575713 5136367 7463151 3171764 4147353 1565645 5173734 3431414 5656471 7574373 3731456 5454536 1456374 5146461 6473515 7313143 3517134 3741465 5635357 1351514 5454717 1514767 6715654 3437156 7645436 1654575 3434647 4753673 4146171 4571656 5453613 5635346 1517536 3175457 3435375 7146734 3134365 7165471 3515671 1317353",
"1512675 2641525 5154641 7672126 1717564 7527271 5257156 1262457 4645427 4514762 5726146 4215767 6474265 2756427 1454572 5142151 4676261 4171747 1252574 7571616 6742515 7141462 4526565 2124757 5212474 6457242 5652717 1517465 6725272 1265642 6765264 2175656 4146127 6562147 5717171 1241574 6765457 1427264 5626457 2747275 4575242 2414725 7172464 2645717 2726546 6565265 2726464",
"7523676 3165237 3171756 6571325 1373612 2565671 2725717 5732151 7176262 1262713 5212126 5637376 7215373 7326165 7163275 2131525 2325363 7571613 1672656 1517565 5375753 3252676 5653257 7236351 2175323 6521367 1717172 5636256 2312127 3262635 6563727 1713253 2757575 1565236 6715657 7253526 3513125 1727376 6765272 7527375 1235716 7326523 7215762 7212636 5713237 1323263 2317125 1525237 1262523",
"1717432 4323761 3124247 7643126 2416734 2327241 6472364 2313467 3736261 7346171 6721374 7146373 3434716 1264642 4672142 6363437 7241463 4137232 2723614 3747236 1312474 2641436 4127271 3614742 6313727 1423617 2726126 4316262 1437474 1474314 6724717 1734347 3461617 7263146 4232767 7173134 2123727 7314673 3612342 4147273 4647236 2137371 2124264 1373676 4371641 7372143 1743474 4346162",
"1437372 3212145 4257573 7134275 2741525 4125347 3515242 4572371 5234712 1724514 5313134 5732157 1747253 2454323 1514742 2317353 1575713 4524375 5717154 2354247 7375271 7574343 2423527 2725214 4717453 1235474 1232754 3154532 2717127 3474575 4513142 7343253 2171734 3412125 5457432 5712373 3513471 7175232 1371727 3252717 5132127 2724237 2727354 7314535 5414574 4515357 1574372",
"1324245 4145362 3256434 5631526 1412654 3432314 5234346 3643432 3146151 5452364 6564265 1252546 5212154 4516242 4165323 2354641 3214535 6363215 4326161 1653432 5451523 2425256 4563145 2313125 1262453 5136362 1542464 6454342 3515236 2123636 3465134 1352514 2434325 3212456 3435361 5252146 1263565 4136262 2414314 3435234 6562364 4521323 6314354 2313154 2453125 3265641 3252151 1212453"};
bool proper(const Word&w,int t){for(int i=0;i<7;++i)if(w[i]<1||w[i]>7||w[i]==t||w[i]==w[(i+1)%7])return false;return true;}
bool miss(const Word&w){for(int i=0;i<7;++i){int a=w[(i+6)%7],b=w[(i+1)%7];if(seed[i][7*(a-1)+b-1]-'0'==w[i])return false;}return true;}
Word transform(const Word&w,const Perm&p,int r,bool f){Word z{};for(int i=0;i<7;++i){int j=(i+r)%7;if(f)j=(7-j)%7;z[j]=p[w[i]];}return z;}
int main(){
 for(int i=0;i<7;++i){if(seed[i].size()!=49)return 1;for(int a=1;a<8;++a)for(int b=1;b<8;++b){int x=seed[i][7*(a-1)+b-1]-'0';if(x<1||x>7||x==a||x==b)return 2;}}
 long long checked=0,compatible=0,witnesses=0,literal=0;
 for(int t=1;t<8;++t){
   std::vector<Word> words;std::stringstream ss(cert[t-1]);std::string s;
   while(ss>>s){if(s.size()!=7)return 3;Word w{};for(int i=0;i<7;++i)w[i]=s[i]-'0';if(!proper(w,t)||!miss(w))return 4;words.push_back(w);++witnesses;}
   Perm p{};std::iota(p.begin(),p.end(),0);long long excluded=0;
   do{if(p[t]!=0)continue;for(int r=0;r<7;++r)for(int f=0;f<2;++f){++checked;bool predicted=(r==0&&f==0&&t!=4);for(int x=0;x<8;++x)if(p[x]!=(x^t))predicted=false;
     if(predicted){++compatible;continue;}
     bool found=false;for(const auto&w:words){auto z=transform(w,p,r,f);if(proper(z,p[0])&&miss(z)){found=true;break;}}
     if(!found){std::cerr<<"Missing witness "<<t<<" "<<r<<" "<<f<<" ";for(int x:p)std::cerr<<x;std::cerr<<"\n";return 5;}++excluded;
   }}while(std::next_permutation(p.begin(),p.end()));
   if(t!=4){Perm q{};for(int x=0;x<8;++x)q[x]=x^t;Word w{};bool ok=true;auto rec=[&](auto&&self,int i)->void{if(i==7){if(!proper(w,t))return;++literal;if(miss(w)&&miss(transform(w,q,0,false)))ok=false;return;}for(w[i]=1;w[i]<8;++w[i])if(w[i]!=t&&(!i||w[i]!=w[i-1]))self(self,i+1);};rec(rec,0);if(!ok)return 6;}
   std::cout<<"t="<<t<<" excluded="<<excluded<<" witnesses="<<words.size()<<"\n";
 }
 std::cout<<"Checked "<<checked<<" relative configurations; "<<compatible<<" compatible, "<<witnesses<<" witness words; "<<literal<<" positive-case words.\n";
 return !(checked==493920&&compatible==6&&witnesses==332&&literal==468720);
}
```

Local replay:
```
t=1 excluded=70559 witnesses=47
t=2 excluded=70559 witnesses=46
t=3 excluded=70559 witnesses=47
t=4 excluded=70560 witnesses=49
t=5 excluded=70559 witnesses=48
t=6 excluded=70559 witnesses=47
t=7 excluded=70559 witnesses=48
Checked 493920 relative configurations; 6 compatible, 332 witness words; 468720 positive-case words.
```

## Next step

A repair must genuinely change the structure of at least four hub-specific rule systems, not merely their coordinate systems. This motivates solving for an entire complementary four-hub class while retaining the four compatible seed worlds, or abandoning this seed and constructing a new pair-cover decomposition. No unrestricted nonexistence conclusion follows, and the original verified-problem count is unchanged.
